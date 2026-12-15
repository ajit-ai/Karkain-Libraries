# Compatibility and dependencies

## Compiler baseline

| Item | Value |
|---|---|
| Minimum compiler | Karkain v1.2.0 (Stable Build) |
| Installed binary used | `Karkain Compiler v1.2.0 (windows/amd64, Stable Build)` |
| Compatibility target | v1.2.x only; no v1.3.0 feature is used |
| Engines exercised | Go front end (full suite) and self-hosted `kcc` (check + four tests + one example) |
| Host used for verification | Windows/amd64 with MinGW-w64 GCC on PATH |

## Language features used

`public func` / `func`, untyped parameters, `let`, `while`, `if` / `else`,
nested arrays, string concatenation and indexing, integer arithmetic
(`+ - * / %`), comparisons, `return`, `assert`, `assert_eq` and the builtins
`len`, `push`, `str`, `substr`, `contains`, `println`.

## Features deliberately not used

- top-level `struct`, typed parameters, `Option`/`Result`, `match`;
- logical `and` / `&&` (multi-condition checks use nested `if`);
- maps, sibling-module `import` inside `src/` (used only by examples);
- `std.*` imports, shell calls, file I/O, networking or package manager APIs;
- byte/bit operations, GPU/NPU/quantum/WASM targets;
- any Rust, Go, C or C++ production dependency.

## Dependencies

| Dependency | Version | Source | Required | Reason |
|---|---|---|---|---|
| Karkain compiler | `>=1.2.0,<1.3.0` | local toolchain | Yes | Compiles and runs `.kark` |
| C compiler for the C23 backend | any host GCC/Clang/MSVC | host | Yes, for `run`/`test` on this baseline | Compiler delegates final code generation |
| Standard Library | v1.2.0 | compiler repo | No | Intentionally unused; avoids overlap |
| Other Karkain library/framework/SDK | — | — | No | None |

No `karkain.toml`, `karkain.lock`, registry entry or KPack artifact is part of
this release. Manifest and distribution decisions remain recorded in
[ADR-0005](../../docs/decisions/0005-package-manifest-deferred.md) and
[ADR-0007](../../docs/decisions/0007-no-package-manifest-for-first-implementation.md).

## Known limitations

- Arrays have value semantics: every mutator returns an updated value and the
  caller must capture it.
- Comparisons yield integer `1` / `0`, not a separate boolean surface.
- `karkain test` cannot resolve `import`; the verification script assembles a
  temporary file from the real module and the real test bodies.
- A whole-suite `karkain test` run may transiently fail with
  `C compilation failed` because tests compile concurrently into one output
  executable on this host. The script runs each test in a fresh directory with
  its own copy of the real suite, uses `--filter` sequentially and retries
  transient failures. This is an environment/compiler limitation, not a library
  workaround in another language.
- `--filter` is a substring match, so `test_graph_bfs` also selects
  `test_graph_bfs_single_vertex`; the script treats that as acceptable as long
  as the requested test passes.
- Interval values are strings; no typed numeric interval values are claimed.
- Both-engine parity is claimed only for the checks listed in
  [VERIFICATION.md](VERIFICATION.md), not for the full 45-test suite.

This library is not a compiler or runtime GA certification and is not labelled
Stable. Promote only after owner review, wider parity evidence and an
independent consumer.
