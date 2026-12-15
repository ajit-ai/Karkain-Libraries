#Requires -Version 5.1
# Verification gate for karkain-collections-extra.
# Runs the real module source against native .kark tests and examples.
param(
    [string]$KarkainExe = 'C:\Users\Lenovo\AppData\Local\Karkain\bin\karkain.exe',
    [string]$CcDir      = 'C:\msys64\mingw64\bin',
    [string]$Engine     = 'go'
)
$ErrorActionPreference = 'Continue'
$pkg = Split-Path -Parent $PSScriptRoot
$module = Join-Path $pkg 'src\collections_extra.kark'
$tests  = Join-Path $pkg 'tests\api_tests.kark'
if (-not (Test-Path -LiteralPath $KarkainExe)) { throw 'Karkain executable not found' }
if (-not (Test-Path -LiteralPath $module)) { throw 'module source not found' }
if (-not (Test-Path -LiteralPath $tests)) { throw 'test source not found' }
if (Test-Path -LiteralPath $CcDir) { $env:PATH = "$CcDir;$env:PATH" }
$env:KARKAIN_ENGINE = $Engine
$enc = New-Object System.Text.UTF8Encoding($false)
$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ('collections-extra-verify-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp | Out-Null
function Invoke-Karkain {
    param([string[]]$CmdArgs)
    & $KarkainExe @CmdArgs 2>&1 | Out-String
}
try {
    Write-Output "COMPILER: $((& $KarkainExe --version 2>&1 | Out-String).Trim())"
    Write-Output "ENGINE: $Engine"
    $check = Invoke-Karkain @('check', $module)
    $code = $LASTEXITCODE
    Write-Output "CHECK module: exit=$code"
    if ($code -ne 0) { Write-Output $check; throw 'module check failed' }

    $suiteText = (Get-Content -LiteralPath $module -Raw) + "`n" + (Get-Content -LiteralPath $tests -Raw)
    # The native test driver compiles tests into an output executable beside
    # the source. Running each test in a fresh directory with its own copy of
    # the real suite avoids transient file/link races on this compiler.
    $testNames = @(Select-String -LiteralPath $tests -Pattern '^func (test_[A-Za-z0-9_]+)' |
        ForEach-Object { $_.Matches[0].Groups[1].Value })
    $passed = 0
    foreach ($name in $testNames) {
        $caseDir = Join-Path $tmp ('case-' + $name)
        New-Item -ItemType Directory -Path $caseDir | Out-Null
        $caseFile = Join-Path $caseDir 'suite_test.kark'
        [System.IO.File]::WriteAllText($caseFile, $suiteText, $enc)
        $attempt = 0
        $ok = 0
        while ($attempt -lt 3 -and $ok -eq 0) {
            $attempt = $attempt + 1
            $out = Invoke-Karkain @('test', $caseFile, '--filter', $name)
            $code = $LASTEXITCODE
            # --filter is a substring match, so a filter may select more than
            # one test (e.g. test_graph_bfs and test_graph_bfs_single_vertex).
            if ($code -eq 0 -and $out -match "PASS\s+$name\s") { $ok = 1 }
        }
        if ($ok -eq 0) {
            Write-Output "FAIL $name (exit=$code, attempts=$attempt)"
            Write-Output $out
            throw "native test failed: $name"
        }
        $passed = $passed + 1
        if ($attempt -eq 1) { Write-Output "PASS $name" } else { Write-Output "PASS $name (attempt $attempt)" }
        try { Remove-Item -LiteralPath $caseDir -Recurse -Force -ErrorAction SilentlyContinue } catch { }
    }
    Write-Output "TEST native: $passed/$($testNames.Count) passed"
    if ($passed -ne 45) { throw 'native test count mismatch' }

    $negative = Join-Path $tmp 'negative_test.kark'
    [System.IO.File]::WriteAllText($negative, "func test_expected_failure() {`n    assert(false)`n}`n", $enc)
    $code = -1
    $attempt = 0
    while ($attempt -lt 3 -and $code -ne 4) {
        $attempt = $attempt + 1
        $null = Invoke-Karkain @('test', $negative)
        $code = $LASTEXITCODE
    }
    Write-Output "TEST negative gate: exit=$code (expected 4, attempts=$attempt)"
    if ($code -ne 4) { throw 'negative gate did not fail deterministically' }

    $exampleDir = Join-Path $tmp 'examples'
    New-Item -ItemType Directory -Path $exampleDir | Out-Null
    Copy-Item -LiteralPath $module -Destination (Join-Path $exampleDir 'collections_extra.kark')
    $examples = Get-ChildItem -LiteralPath (Join-Path $pkg 'examples') -Filter '*.kark'
    foreach ($example in $examples) {
        Copy-Item -LiteralPath $example.FullName -Destination (Join-Path $exampleDir $example.Name)
        $out = Invoke-Karkain @('run', (Join-Path $exampleDir $example.Name))
        $code = $LASTEXITCODE
        Write-Output "RUN example $($example.Name): exit=$code"
        Write-Output $out
        if ($code -ne 0) { throw "example $($example.Name) failed" }
        if ($out -notlike '*OK*') { throw "example $($example.Name) missing OK marker" }
    }
    Write-Output 'VERIFY: ALL GATES PASSED'
}
finally {
    try { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue } catch { }
}
