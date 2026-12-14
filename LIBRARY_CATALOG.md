# Library catalog — audited candidates and classification

This catalogue applies the rules in
[`PACKAGE_STANDARD.md`](PACKAGE_STANDARD.md) to the evidence in
[`docs/AUDIT-EVIDENCE.md`](docs/AUDIT-EVIDENCE.md). A domain is **not**
approved as a library merely because it appears in a list of possible domains.
Where a domain contains both everyday and advanced functionality it is split
into separate rows so each row has exactly one classification.

## Classification vocabulary

| Classification | Meaning |
|---|---|
| **Standard Library** | Everyday functionality that should remain importable from the compiler repo. Do not create an installable package. |
| **Specialized Library** | Optional, advanced functionality justified by a real gap and feasible in the verified Karkain subset. |
| **Existing Framework** | Already covered by an independent framework repository. Do not duplicate it here. |
| **Existing SDK** | Already covered or explicitly owned by an SDK repository. Do not duplicate it here. |
| **Deferred** | Requires further research, a compiler/runtime prerequisite, or evidence that does not yet exist. |

Status labels are defined in [`README.md`](README.md): **Verified**,
**Partial**, **Planned**, **Absent**. Status describes evidence; classification
describes ownership.

## Decision rules applied

1. Basic numeric types, common math, strings, essential collections and basic
   file I/O stay in the Standard Library.
2. Advanced functionality may become an optional Specialized Library only when
   it does not duplicate a Standard Library module, framework or SDK.
3. Source presence, a README, a directory or a passing repository-local test
   does not establish a capability or justify a package.
4. Anything requiring an unreachable compiler feature, host-only shell calls,
   byte/bit operations with no verified surface, or a package manager that does
   not exist is Deferred.
5. Framework tests are evidence about that framework against its stated
   compiler baseline; they are not proof of compiler/runtime GA readiness.

## Audited catalogue

| Domain / area | Classification | Status | Evidence | Rationale |
|---|---|---|---|---|
| Collections — arrays, maps, stack, queue, deque, set | **Standard Library** | Verified | `std.collections` 24 helpers; `std.generics` 12 helpers; gates `TestPhase109_*`, `TestPhase146B_*` | Everyday containers are already frozen/stable; no package required. |
| Collections — advanced (binary heap, union-find, graph adjacency, trie, interval map, persistent vector) | **Specialized Library** | Planned | No equivalent in `stdlib/`; feasible with arrays, maps and value-returning mutators | Small, reusable, high-value first-set candidate. Must not re-implement stack/queue/set. |
| Algorithms — search, sort, min/max, factorial, GCD | **Standard Library** | Partial | `examples/02-algorithms/`, `examples/algorithms/`; no importable algorithms module in `stdlib/` | Everyday algorithms belong upstream. Do not package copied example code. |
| Algorithms — graph traversal, topological sort, string distance, dynamic-programming suites | **Specialized Library** | Planned | Builds on advanced collections; not present as an importable module | Justified only after the advanced collections API exists. |
| Text processing — strings, ASCII case mapping, UTF-8 round-trip, hex/Base64 | **Standard Library** | Verified | `std.string` 28, `std.encoding` 7; `TestPhase109_*`, `TestPhase117_*` | Basic text handling is already gated. |
| Text processing — regular expressions, subword tokenization, Unicode property tables | **Deferred** | Absent | `KARKAIN-AI-READINESS.rst`: tokenizer/transformer absent; no regex source found | Needs feasibility research and possibly new runtime primitives. |
| Serialization — JSON field access, DOM/serialize | **Standard Library** | Verified | `std.json` 6; `TestPhaseV121_StdlibPathAndJsonBothEngines` | Do not create a competing JSON package. |
| Serialization — CSV | **Specialized Library** | Planned | `KARKAIN-AI-READINESS.rst`: CSV absent; feasible with strings/arrays | Clear gap, easy to test deterministically, useful across data processing. First-set candidate. |
| Serialization — XML, Protocol Buffers, MessagePack | **Deferred** | Absent | No implementation found in audited sources | Requires schema decisions and byte-level feasibility evidence. |
| Compression — gzip/zlib/deflate/tar | **Deferred** | Absent | `KARKAIN-AI-READINESS.rst`: compression absent; encoding docs note no bitwise operators | Cannot be designed honestly until byte/bit or builtin feasibility is established. |
| Cryptography — SHA-256, SHA-512, hex/Base64 codecs | **Standard Library** | Verified | `std.crypto` 2, `std.encoding` 7; NIST/RFC vectors | Basic digest/codec surface already exists. |
| Cryptography — HMAC, AEAD, KDF, signatures, secure RNG | **Deferred** | Partial | `stdlib/random/random.kark` documents no-op seed/shuffle; no bitwise operators in canonical source | Prerequisites missing. Do not ship a false-security package. |
| Database — SQL-text subset, SQLite-backed execution | **Standard Library** | Verified | `std.db` 43 total / 20 documented public; `TestPhase132_StdlibGoldens*` | Core DB access is already in the compiler repo (C backend). |
| Database — ORM, migrations, connection pooling, embedded KV | **Existing SDK** | Planned | `Karkain-Database-SDK` module boundaries; `src/connection.kark` is a stub | Owned by the SDK; no duplication here. |
| Networking — TCP/UDP, HTTP/1.1, WebSocket, address validation | **Standard Library** | Verified | `std.net`, `std.http`, `std.netaddr`; `TestPhase132_StdlibGoldens*`, `TestPhaseNATNetAddr_` | C-backend coverage exists; native-target networking is explicitly refused. |
| Networking — routing, middleware, auth, service framework | **Existing SDK** | Partial | `Karkain-Web-SDK` boundaries; `src/http.kark` only exposes `http_health()` | SDK owns application-shaped HTTP APIs. |
| Data processing — named pipeline stages, numeric datasets | **Existing Framework** | Verified | `Karkain-DataFramework` `src/dataframework.kark` (265 lines), `scripts/verify.ps1`, repo-local VERIFIED at `v1.2.0` | Already implemented as a framework; a new package would duplicate it. Verified is repo-local and is not compiler/runtime GA evidence. |
| Data processing — streaming/ETL/visualization workspaces | **Deferred** | Absent | No verified importable source found in audited repos | Requires an audited owner and feasibility evidence before classification. |
| Mathematics — abs, gcd, lcm, factorial, basic arithmetic helpers | **Standard Library** | Partial | `std.math` 15; later reconciliation reports exact-stdout witnesses but docs conflict on importability | Basic math stays upstream; resolve upstream doc conflict before relying on it. |
| Mathematics — vector/matrix/small-tensor operations | **Standard Library** | Verified | `std.numerics` 40 functions, both-engine goldens | Reusable numeric foundation already exists. |
| Linear algebra — decompositions, sparse matrices, BLAS-class kernels | **Specialized Library** | Planned | `KARKAIN-AI-READINESS.rst`: no library beyond small-matrix helpers | Advanced and optional; depends on `std.numerics`, not a replacement for it. |
| Statistics — descriptive statistics, correlation, percentiles, regression | **Specialized Library** | Planned | `examples/12-scientific-computing/03_statistics.kark` only; no importable module | Small, feasible, high reusability; build on `std.numerics`. |
| Optimization — gradient descent, simple solvers | **Specialized Library** | Planned | `examples/10-machine-learning/02_gradient_descent.kark` only | Feasible as a bounded library; do not imply training/ML capability. |
| Scientific computing — deterministic numerical kernels and simulation helpers | **Specialized Library** | Planned | `Karkain-Scientific-Computing`: research/design complete, implementation NOT STARTED | Keep as an independently versioned library; reuse `std.numerics`. |
| Scientific computing — geometry, Mesh, spatial indexes | **Deferred** | Absent | No source or gate found in audited repositories | Needs primitives and use-case evidence. |
| Tensor computing — tensor value type, autograd, distributed tensors | **Deferred** | Partial | `pkg/tensor` and `pkg/sema/autodiff.go` are UNIT ONLY and unreachable from `.kark`; no language tensor type | Long-term compiler/runtime prerequisite; keep out of foundational design. |
| Machine learning — layers, optimizers, model formats, inference | **Deferred** | Partial | six goldened AI/ML examples; no `std.ai`, `tensor()` or `infer()`; no tokenizer/model format | Long-term architecture only. |
| Quantum computing — circuits, gates, error correction, QIR/QASM surface | **Deferred** | Absent | `examples/11-quantum/` has 0 `.kark`; `Karkain/ROADMAP.md` marks quantum language surface Not Yet Implemented | Long-term; do not create placeholders. |
| Multimedia — image, audio, video codecs | **Deferred** | Absent | No implementation found in audited sources | No byte/media primitives or evidence yet. |
| Application lifecycle — config, logging, errors, services, shutdown | **Existing SDK** | Partial | `Karkain-Application-SDK` `src/app.kark`; Go-engine validated path only | SDK owns product-shaped lifecycle APIs. |
| Concurrency and actors — spawn/join, channels, actor state models | **Existing Framework** | Verified | language concurrency is Stable Core with `kcc` parity; `Karkain-Actor` and `Karkain-Concurrency` have `scripts/verify.ps1` gates | Do not create a competing concurrency package. Framework verification is repo-local at `v1.2.0`, not GA evidence. |

## Candidates explicitly not approved

The following are recorded for long-term architecture only. They must not get
directories, manifests, READMEs or tests in this phase:

- tensor computing, autograd, model training and LLM inference;
- quantum computing and multimedia;
- compression and advanced cryptography;
- regex/tokenization, XML, Protocol Buffers and MessagePack;
- BLAS-class kernels, sparse linear algebra and geometry;
- any re-packaging of `std.json`, `std.generics`, `std.http`, `std.db`,
  `std.numerics`, `Karkain-DataFramework` or the SDK module boundaries.

## Next classification review

Revisit Deferred rows only when a located gate or a compiler/runtime change
provides new evidence. Record the change in
[`docs/AUDIT-EVIDENCE.md`](docs/AUDIT-EVIDENCE.md) and add an ADR if ownership
changes. The first implementation set is defined in
[`ROADMAP.md`](ROADMAP.md).
