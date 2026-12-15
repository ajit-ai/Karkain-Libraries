# Roadmap — phased development plan

This roadmap sequences work from evidence, not from the size of the candidate
catalogue in [`LIBRARY_CATALOG.md`](LIBRARY_CATALOG.md). No implementation is
planned in Foundation Phase 01. Advanced AI/ML, tensor, quantum, compression and
multimedia work remains in the long-term architecture and must not distort the
foundational package design.

## Guiding constraints

- Baseline: capabilities verified in `ajit-ai/Karkain` at the audited revision;
  v1.3.0 GA is in progress and is not assumed to be released.
- Do not duplicate `stdlib`, an existing framework or an existing SDK.
- Prefer functionality expressible in the canonical `.kark` subset verified by
  the framework repositories: arrays, strings, maps, value-returning mutators,
  arithmetic and documented builtins.
- Avoid byte/bit operations, host shell calls, unreachable compiler internals
  and package-manager features that are not implemented.
- Each phase ends with an evidence report, not just a directory or README.

## Phase 0 — Foundation (this phase, current)

**Goal:** agree the architecture and classification before writing code.

Deliverables:

- root introduction, roadmap, catalogue, package standard and contributing
  guide;
- evidence index with located repository paths, gates and limitations;
- initial Markdown, reStructuredText and HTML documentation conventions;
- ADRs for monorepo layout, `.kark` first, evidence labels, no KPack dependency,
  deferred manifest decision and documentation formats;
- a PR to `main`, reviewed and merged by the repository owner.

Explicit non-deliverables:

- no library implementation;
- no `packages/` directory or placeholder library directories;
- no manifest based on invented tooling;
- no changes to other Karkain repositories.

**Exit criterion:** classifications and open decisions are recorded honestly.

## Phase 1 — Smallest useful initial library set

**Goal:** prove the package standard with two small, independent, high-reuse
libraries that fill real gaps and avoid every existing owner.

| Library | Scope | Why first |
|---|---|---|
| `karkain-collections-extra` | binary heap, union-find, graph adjacency with BFS/DFS/topological sort, interval map; explicitly not stack/queue/set/deque | `std.collections` and `std.generics` already cover basics; advanced structures are absent, broadly reusable, and feasible with arrays/maps and value-returning mutators |
| `karkain-csv` | deterministic CSV parse/serialize with configurable delimiter, quoting rules and explicit error behavior | CSV is recorded as absent; string-based implementation is feasible; complements `std.json` without duplicating it |

Boundaries:

- no networking, database, file-path or concurrent behavior in either library;
- no dependency on an SDK, framework or package registry;
- no reimplementation of `std.collections`, `std.generics` or `std.json`;
- callers supply strings/arrays; I/O remains in `std.io`.

**Sequence inside Phase 1:**

1. resolve the manifest/workspace decision register in
   [`PACKAGE_STANDARD.md`](PACKAGE_STANDARD.md) §9 and record it as an ADR;
2. implement `karkain-collections-extra` end to end (source, tests, example,
   compatibility, verification report, changelog);
3. repeat for `karkain-csv`, reusing the verified conventions;
4. run a cross-library consistency check (versions, links, status labels).

**Current status (Phase 02):** item 1 is resolved by
[ADR-0007](docs/decisions/0007-no-package-manifest-for-first-implementation.md);
`karkain-collections-extra` is implemented and **Verified** on Karkain v1.2.0.
`karkain-csv` is not yet started. Only the authorized `karkain-collections-extra`
directory exists.

**Exit criterion:** both libraries reach at least **Draft**, preferably
**Verified** on a named compiler baseline; no other library directory exists.

## Phase 2 — Deterministic numeric and data utilities

**Goal:** add utilities with clear reuse and low prerequisite risk.

Candidate libraries, each authorized separately:

- `karkain-statistics` — descriptive statistics, percentiles, correlation and
  simple linear regression built on `std.numerics`;
- `karkain-linear-algebra` — bounded advanced operations (decompositions,
  sparse representations) only where `std.numerics` small-matrix helpers are
  insufficient.

Do not add optimizers with ML claims here; simple optimization may be added to
`karkain-statistics` only with an explicit non-ML boundary.

**Prerequisites:** Phase 1 conventions plus a resolved compiler baseline.

## Phase 3 — Prerequisite research before security libraries

**Goal:** make advanced cryptography honest rather than plausible.

Research items:

- verify byte/bit or builtin support needed for HMAC, AEAD, KDF and signatures;
- assess whether a deterministic, portable RNG is feasible, given that
  `stdlib/random/random.kark` documents no-op seed/shuffle functions;
- coordinate with the compiler repository for any missing primitive.

No cryptographic library is created until the prerequisite research has a
located gate or an ADR explicitly approves a constrained subset. Do not label
anything production-ready for security use on the basis of a directory, README
or test.

## Phase 4 — Scientific computing, coordinated not duplicated

**Goal:** provide an optional numerical kernel only after coordinating with
`Karkain-Scientific-Computing`, whose README records research complete and
implementation not started.

Rules:

- reuse `std.numerics` and any Phase 2 utilities;
- choose one owner for numerical kernels; do not fork the same API into two
  repositories;
- geometry and spatial indexes stay Deferred until a concrete use case and
  gate exist.

## Long-term architecture (not scheduled)

Kept visible so foundational design does not preclude them:

- tensor computing and autograd — requires a language-reachable tensor value
  and native float support; compiler-internal `pkg/tensor` and autodiff are
  UNIT ONLY;
- machine learning, model formats and inference — requires tensor runtime,
  tokenizer and optimizer prerequisites;
- quantum computing — no language surface and zero quantum examples today;
- multimedia — requires media/byte primitives;
- compression and advanced serialization — requires byte/bit feasibility;
- regex/tokenization, XML, Protocol Buffers, MessagePack.

These rows stay Deferred in the catalogue. Do not create empty directories or
placeholder manifests for them.

## Review triggers

Reopen classification when:

- a named compiler gate changes the capability evidence in
  [`docs/AUDIT-EVIDENCE.md`](docs/AUDIT-EVIDENCE.md);
- an existing framework or SDK repository changes ownership of a domain;
- package-manager support becomes stable enough to resolve the manifest
  decision;
- the repository owner authorizes a new library slice.
