# Audit evidence index

This file is the source of truth for claims made in
[`../LIBRARY_CATALOG.md`](../LIBRARY_CATALOG.md) and
[`../README.md`](../README.md). It records where each finding came from and how
strong the evidence is. Do not promote a classification here without adding a
located file, gate or executable command.

## Audited baselines

| Repository | Audited reference | Notes |
|---|---|---|
| [`ajit-ai/Karkain`](https://github.com/ajit-ai/Karkain) | `main` at `831bf84a8688c5e122c0547c23982cb185663fe9` (2026-12-12) | `VERSION` = `1.2.0`. `docs/audit/` contains v1.3.0 GA slice baselines through `S3D2D`; these are in-tree work, not a claim of released GA. |
| [`ajit-ai/Karkain-Libraries`](https://github.com/ajit-ai/Karkain-Libraries) | `main` at `b1deea0` before this branch | Contained only `README.md` with a title. |
| [`ajit-ai/Karkain-DataFramework`](https://github.com/ajit-ai/Karkain-DataFramework) | default branch `main`, `VERSION` `0.1.0-dev` | Claims verification against Karkain tag `v1.2.0`, commit `77d70693e1e3134dac312a303bffafa7d50fa988`. |
| [`ajit-ai/Karkain-Actor`](https://github.com/ajit-ai/Karkain-Actor) | default branch `main`, `VERSION` `0.1.0-dev` | Same `v1.2.0` baseline claim. |
| [`ajit-ai/Karkain-Concurrency`](https://github.com/ajit-ai/Karkain-Concurrency) | default branch `main`, `VERSION` `0.1.0-dev` | Same `v1.2.0` baseline claim. |
| [`ajit-ai/Karkain-Application-SDK`](https://github.com/ajit-ai/Karkain-Application-SDK) | default branch `main`, `VERSION` `0.1.0` | Status: foundation established; first slice in progress. |
| [`ajit-ai/Karkain-Web-SDK`](https://github.com/ajit-ai/Karkain-Web-SDK) | default branch `main`, `VERSION` `0.1.0` | Same foundation status. |
| [`ajit-ai/Karkain-Systems-SDK`](https://github.com/ajit-ai/Karkain-Systems-SDK) | default branch `main`, `VERSION` `0.1.0` | Same foundation status. |
| [`ajit-ai/Karkain-Database-SDK`](https://github.com/ajit-ai/Karkain-Database-SDK) | default branch `main`, `VERSION` `0.1.0` | Same foundation status. |
| [`ajit-ai/Karkain-Scientific-Computing`](https://github.com/ajit-ai/Karkain-Scientific-Computing) | default branch `main`, `VERSION` `0.1.0` | README: research and product design complete; implementation not started. |

Finder's note: the audited compiler checkout was downloaded into a temporary
directory for read-only inspection. No compiler, Standard Library, framework
or SDK repository was modified.

## Status labels used here

| Label | Meaning |
|---|---|
| **Verified** | An identified gate executes a program that imports/exercises the capability and checks output. |
| **Partial** | Source or docs exist and some evidence exists, but coverage, parity, determinism or importability is incomplete. |
| **Planned** | Designed, proposed or explicitly marked as future work; no implementation in the audited source. |
| **Absent** | No implementation found in the audited source. |

## 1. Karkain Standard Library

### Implemented and verified

Source: `Karkain/stdlib/<module>/<module>.kark`; module list and claims in
`Karkain/docs/source/stdlib/index.rst`. Executable gate names are recorded in
`Karkain/docs/audit/KARKAIN-STDLIB-CAPABILITY-MATRIX.rst`.

| Module | Function count (audited) | Gate evidence |
|---|---|---|
| `std.string` | 28 | `TestPhase109_*`, `TestPhase132_StdlibGoldens*`, `TestPhase117_*` |
| `std.collections` | 24 | `TestPhase109_*`, `TestPhase132_StdlibGoldens*` |
| `std.io` | 11 | `TestPhase109_*`, `TestPhase132_StdlibGoldens*` |
| `std.encoding` | 7 | `TestPhase109_*`, `TestPhase117_StdlibMalformedInput` |
| `std.crypto` | 2 | `TestPhase109_*` (NIST SHA-256/SHA-512 vectors) |
| `std.testing` | 9 | `TestPhase132_StdlibGoldens*` |
| `std.numerics` | 40 | `TestPhase132_StdlibGoldens*`, Phase 114 goldens |
| `std.net` | 10 | `TestPhase132_StdlibGoldens*` (C backend only; native target refuses `net_*`) |
| `std.http` | 21 | `TestPhase132_StdlibGoldens*` via `examples/07-web/02_http_codec.kark` |
| `std.db` | 43 total / 20 documented public | `TestPhase132_StdlibGoldens*` via `examples/06-database/01_db_crud.kark` |
| `std.path` | 9 | `TestPhaseV121_StdlibPathAndJsonBothEngines` |
| `std.json` | 6 | Same gate as `std.path` |
| `std.generics` | 12 | `TestPhase146B_*`, `TestPhase146C_StdlibGenericsKCC` |

`std.numerics` source (`stdlib/numerics/numerics.kark`, 478 lines) contains
vector, matrix and small-tensor helpers, activations, loss functions and an MLP
forward example foundation. `std.generics` source
(`stdlib/generics/generics.kark`) contains persistent stack, queue, deque and
set operations.

### Present but incompletely verified

- `std.env`, `std.process`, `std.config`: the dated matrix marks them
  UNVERIFIED because they are shell/PowerShell backed; the later reconciliation
  section reports that they gained both-engine gates in later increments.
  Treat as **Partial** until a stable-baseline gate is named.
- `std.filesystem`: **Partial**. The reconciliation reports it executes when
  `std.env` is imported but fails when imported alone.
- `std.core`, `std.math`: **Partial** in the dated matrix; the reconciliation
  reports later exact-stdout witnesses. Documentation contradicts itself on
  importability (`stdlib/index.rst` vs `stdlib/not-implemented.rst`).
- `std.time`, `std.random`, `std.log`: **Partial / UNVERIFIED**. `stdlib/random/random.kark` documents that `random_shuffle` and `random_seed` are functional no-ops in the shell-backed surface; only the pure `random_seeded` helper is deterministic. `stdlib/time/time.kark` has pure duration formatting but shell-backed helpers; `std.log` imports `std.time`.
- `std.system`, `std.gpu`, `std.async`: source exists but is documented as not importable in `stdlib/not-implemented.rst` (non-canonical syntax, `import "libc"`, no runtime builtin backing).
- `std.netaddr`: documented in `docs/source/stdlib/netaddr.rst` with gate `TestPhaseNATNetAddr_`, but absent from the main module table in `stdlib/index.rst`.

### Planned / absent

- `std.memory`, `std.concurrency`, `std.diagnostics`: explicitly listed as
  having no directory or source file in `stdlib/not-implemented.rst`.
- CSV, XML, compression and streaming formats: `docs/audit/KARKAIN-AI-READINESS.rst`
  states they are absent.
- A language-reachable tensor type, autodiff, tokenizer, transformer or model
  format: `KARKAIN-AI-READINESS.rst` classifies these as UNIT ONLY, NOT
  EXECUTABLE or ABSENT.

### Documentation inconsistencies found

- `stdlib/index.rst` module table omits `std.generics`, although
  `docs/source/status/scope.rst` lists it as Stable Core and the capability
  matrix records gated verification.
- `stdlib/index.rst` and `stdlib/not-implemented.rst` disagree on `std.core`,
  `std.math`, `std.time`, `std.filesystem` and `std.process`.
- Declared-vs-documented function counts differ for `string`, `core`, `http`
  and `db` (capability matrix, "API completeness and anomalies").
- `TestPhase109_StdlibAssemblyPullsModules` is recorded as known-red on a
  pristine checkout. A red gate is evidence, not permission to claim success.

## 2. Existing framework responsibilities

The following independent repositories call themselves frameworks and contain
real `.kark` sources, native tests, examples and a `scripts/verify.ps1` gate.
They are verified against the Karkain `v1.2.0` tag in their own
`COMPATIBILITY.md` files; that does not establish v1.3.0 GA readiness.

| Repository | Source | Findable API | Scope boundary stated in source |
|---|---|---|---|
| `Karkain-DataFramework` | `src/dataframework.kark` (265 lines) | named pipelines, additive stages, numeric datasets, filter/map/reduce-style helpers | no file, DB or worker I/O; arrays are values; mutating helpers return the updated value |
| `Karkain-Actor` | `src/actors.kark` (216 lines) | named actor, mailbox, post/receive ordering | models mailboxes only; no thread spawn or scheduling |
| `Karkain-Concurrency` | `src/concurrency.kark` (303 lines) | scheduler state `[name, state]`, submit/advance/state queries | state model only; no thread execution |

Evidence notes common to all three:

- `README.md`: "VERIFIED - module, native tests, integration and example
  executed with the real compiler"; `COMPATIBILITY.md` pins compiler archive
  SHA-256 and the release tag.
- `karkain.toml` exists with version `0.1.0-dev`.
- `karkain test` cannot resolve `import`, so `scripts/verify.ps1` assembles
  native test programs from the real module source plus test bodies in a
  temporary directory. Tests must call the real source, never a copy.
- Verified language subset: `func`, untyped parameters, `let`, `while`,
  `if`/`else`, arrays, strings, comparisons, `assert`/`assert_eq`, `public
  func`, sibling-module `import`. Limitations: no top-level `struct`, no
  logical `and`/`&&`, array value semantics, integer `1/0` comparison results.
- No cross-platform, WASM, GPU, NPU, quantum, networking or database claim is
  made by these repositories.

## 3. Existing SDK responsibilities

| Repository | Source state | Stated first product | Evidence strength |
|---|---|---|---|
| `Karkain-Application-SDK` | `src/app.kark` (328 lines), uses `type AppState struct`, `Result`, `import std.log` / `std.env` | application lifecycle, configuration, logging, error handling, service, shutdown | **Partial**: foundation established, first slice in progress; `docs/source/compatibility.rst` says the currently validated engine is Go and `kcc` is not usable on the host |
| `Karkain-Web-SDK` | `src/http.kark` (9 lines): `http_health()` only | routing, request parsing, JSON responses, middleware, validation, error handling | **Partial**: module boundary only; no routing or middleware implementation found |
| `Karkain-Systems-SDK` | `src/system.kark` (11 lines): `system_info()` returns `"unknown"`, `system_proc_run()` returns `0` | system inspection, file I/O, child process execution | **Partial**: placeholders, not working capabilities |
| `Karkain-Database-SDK` | `src/connection.kark` (12 lines): `db_connect()` returns `"connected"`, `db_disconnect()` returns `true` | connections, parameterized queries, CRUD, transactions | **Partial**: placeholders over `std.db`; no transaction implementation found |

All four SDKs declare minimum compiler `v1.2.0` and compatibility target
`v1.2.x` in `README.md` and `docs/source/compatibility.rst`. Their own
`docs/source/api.rst` files describe the intended module boundaries, not
verified implementations. Passing their tests does not establish compiler or
runtime GA readiness.

## 4. Existing specialized / reusable work

- `Karkain-Scientific-Computing`: `README.md` marks research and product design
  COMPLETE, repository creation COMPLETE, implementation NOT STARTED;
  `src/numerics_r2.kark` and `src/main.kark` exist but the project does not
  claim a finished library.
- Compiler-internal, **unit-only** components from
  `KARKAIN-AI-READINESS.rst`: `pkg/math` (Math IR, ~60 unit tests),
  `pkg/tensor` (shape/graph/gradient), `pkg/sema/autodiff.go` (unreachable from
  `.kark` because the parser cannot produce `TensorStmt`), `pkg/npu` plus
  vendor adapters, `pkg/backend/cpu`. These are not library APIs.
- Examples are reusable demonstrations, not importable libraries:
  `Karkain/examples/` has 15 top-level numbered categories and 61 `.kark`
  programs. `09-ai` has 3, `10-machine-learning` has 3,
  `12-scientific-computing` has 4, `14-security` has 4; `11-quantum` has 0.
  A second corpus under `examples/algorithms/` has 22 algorithm demonstrations.
  Their goldens prove example behavior, not a published API.

## 5. Dependencies, overlaps and gaps

| Area | Overlap found | Consequence for this repository |
|---|---|---|
| Collections | `std.collections` (24 helpers) + `std.generics` (stack/queue/deque/set) | Do not re-package basic collections; only genuinely advanced structures are candidates. |
| Algorithms | basic search/sort/factorial examples in `examples/02-algorithms` and `examples/algorithms` | Do not ship copied example code as a library. |
| Text/data | `std.string`, `std.encoding`, `std.json`; CSV/XML/compression absent | CSV is a feasible gap; JSON must not be duplicated. |
| Math/numerics | `std.math` + `std.numerics` (40 functions) | Advanced linear algebra may be justified; vector basics are not. |
| Data processing | `Karkain-DataFramework` pipeline primitives | New data-pipeline package would duplicate an existing framework. |
| Concurrency/actors | language `spawn`/`join`/`channel`/`actor` (Stable Core in `status/scope.rst`) plus `Karkain-Actor` and `Karkain-Concurrency` state models | Do not create a competing concurrency library. |
| HTTP/database | `std.http`, `std.db`, `Karkain-Web-SDK`, `Karkain-Database-SDK` | SDKs own application-shaped APIs; no specialized network/DB library in the first set. |
| Crypto | `std.crypto` SHA-256/SHA-512, `std.encoding` codecs; RNG is weak/host-dependent | Advanced crypto requires an RNG and byte-operation prerequisite first. |
| ML/tensor/quantum | compiler-internal unit-only code; zero quantum examples; no language tensor surface | Long-term only; keep out of foundational design. |

## 6. Packaging and distribution evidence

- `Karkain/docs/source/tools/packages.rst` documents `karkain.toml`,
  `karkain.lock`, local and git sources, and an experimental local-only
  registry. It explicitly says the registry is local-only and remote
  `pkg search`/`pkg info` are unserved.
- `Karkain/docs/source/status/scope.rst` classifies the package manager as
  Experimental.
- `Karkain/docs/audit/V1.3.0-KCC-PM-DEPS.md` records that only `pkg deps`
  (without `--tree`/`--outdated`) routes to `kcc`; other package commands stay
  Go-owned.
- A repository-wide search of `ajit-ai/Karkain` found no occurrence of the
  string `KPack`. This repository therefore defines no KPack dependency and
  assumes no KPack command or package format.
- Consequence: a manifest format for libraries is a **proposed requirement**,
  not an implemented convention here. See
  [`../PACKAGE_STANDARD.md`](../PACKAGE_STANDARD.md) and ADR-0004/ADR-0005.

## Audit limitations

- Findings are based on public repository contents at the dates/revisions
  above. No gate was re-run locally in this task; gate names are quoted from
  repository documentation, not independently re-executed.
- The v1.3.0 GA work in `Karkain/docs/audit/` is treated as in-progress. No
  GA-ready compiler, runtime or native stdlib support is assumed.
- Framework `VERIFIED` labels are repository-local claims against the
  `v1.2.0` tag. They are not evidence of compiler/runtime GA readiness.
- Some upstream documentation contradicts itself. Contradictions are recorded
  rather than silently resolved.
