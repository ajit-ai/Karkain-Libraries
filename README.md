# Karkain Specialized Libraries

Official project introduction for the **Karkain Specialized Libraries** — a
collection of independently versioned, optional libraries for the Karkain
programming-language ecosystem.

> **Project status: Foundation Phase 01 — architecture and audit only.**
> This repository currently contains documentation and architecture decision
> records. No library is implemented here yet, and no library directory has
> been pre-created for a proposed package.

## Vision

Karkain has a real standard library, a working compiler toolchain, several
framework repositories and a growing set of SDK repositories. Everyday
functionality belongs in the compiler's Standard Library; advanced, optional
and fast-moving functionality belongs in separate libraries that users adopt
only when they need it.

This repository is the home for those optional libraries. Its goals are:

- keep the compiler Standard Library small and stable;
- give advanced domains a maintainable place to live without forcing an
  installation requirement on every Karkain program;
- make every capability claim traceable to executable evidence;
- avoid duplicating what the Standard Library, an existing framework or an
  existing SDK already provides.

## Scope

### In scope

- Audited classification of candidate library domains.
- A monorepo structure for multiple independently maintained libraries.
- Package, versioning, dependency, testing and release conventions.
- Documentation conventions for Markdown, reStructuredText and HTML.
- Architecture decision records (ADRs) for structural decisions.

### Out of scope for this phase

- Library implementation, including placeholder or empty `src/` directories.
- Changes to the Karkain compiler, Standard Library, frameworks or SDKs.
- Introducing Rust, Go or C as a mandatory production dependency for a library.
- Introducing a KPack dependency or assuming KPack commands/package format
  exist. KPack is outside the current Karkain v1.3.0 GA scope.
- Claiming compiler or runtime GA readiness from a passing framework test.

See [LIBRARY_CATALOG.md](LIBRARY_CATALOG.md) for the audited classification and
[ROADMAP.md](ROADMAP.md) for the implementation sequence.

## Ecosystem baseline

The audit was performed against the following evidence, not against an
assumed API surface:

| Component | Evidence used |
|---|---|
| Karkain compiler/language | `ajit-ai/Karkain`, `main` at `831bf84a8688c5e122c0547c23982cb185663fe9`, `VERSION` = `1.2.0`; `docs/audit/` records v1.3.0 GA work in progress |
| Standard Library | `Karkain/stdlib/` and `Karkain/docs/source/stdlib/`, plus `KARKAIN-STDLIB-CAPABILITY-MATRIX.rst` |
| Compiler capability audits | `KARKAIN-AI-READINESS.rst`, `KARKAIN-FOUNDATION-STATUS.rst`, `docs/source/status/scope.rst` |
| Existing frameworks | `Karkain-DataFramework`, `Karkain-Actor`, `Karkain-Concurrency` |
| Existing SDKs | `Karkain-Application-SDK`, `Karkain-Web-SDK`, `Karkain-Systems-SDK`, `Karkain-Database-SDK` |
| Related project | `Karkain-Scientific-Computing` (research/design, implementation not started) |

Full paths, gate names and limitations are recorded in
[docs/AUDIT-EVIDENCE.md](docs/AUDIT-EVIDENCE.md).

## Status vocabulary

The same four labels are used across this repository:

- **Verified** — implemented and exercised by an identified executable gate.
- **Partial** — present but incompletely verified (source only, one engine,
  undocumented, or host-dependent).
- **Planned** — designed or proposed, with no implementation here.
- **Absent** — missing or unsupported in the audited sources.

A label always names its evidence source. A **Verified** result inside a
framework or SDK repository is evidence about that repository against its
stated compiler baseline; it is not proof of compiler or runtime GA readiness.

## Proposed architecture

A monorepo with independently versioned packages is the recommended initial
architecture. Each library will own its version, source, tests, examples,
documentation and release notes under `packages/<library-name>/`. Shared
policy documents stay at the repository root. No package directory is created
until a library is authorized for implementation.

```text
Karkain-Libraries/
├── README.md, ROADMAP.md, LIBRARY_CATALOG.md,
│   PACKAGE_STANDARD.md, CONTRIBUTING.md
├── docs/
│   ├── AUDIT-EVIDENCE.md
│   ├── decisions/           # ADRs and ADR index
│   └── source/              # reStructuredText + HTML conventions
└── packages/                # proposed only; not created in Phase 01
    └── <library-name>/
        ├── VERSION, README.md, CHANGELOG.md
        ├── src/             # .kark implementation
        ├── tests/           # tests calling real source
        ├── examples/        # executable examples
        └── docs/            # package-level RST/HTML/Markdown
```

The rationale and unresolved decisions are in
[PACKAGE_STANDARD.md](PACKAGE_STANDARD.md) and
[docs/decisions/](docs/decisions/README.md).

## Implemented libraries

- [`karkain-collections-extra`](packages/karkain-collections-extra/README.md)
  `0.1.0` — binary min-heap, union-find, directed graph BFS/DFS/topological
  sort and interval map, implemented in `.kark`. **Verified** on Karkain v1.2.0
  with 45 native tests and three executable examples; not Stable/GA-certified.

No other library has been implemented.

## Documentation map

- [ROADMAP.md](ROADMAP.md) — phased development order and smallest first set.
- [LIBRARY_CATALOG.md](LIBRARY_CATALOG.md) — audited candidates and
  classifications.
- [PACKAGE_STANDARD.md](PACKAGE_STANDARD.md) — package and release conventions.
- [CONTRIBUTING.md](CONTRIBUTING.md) — contribution and quality expectations.
- [docs/AUDIT-EVIDENCE.md](docs/AUDIT-EVIDENCE.md) — source of truth for audit
  findings.
- [docs/README.md](docs/README.md) — documentation structure and formats.
- [docs/decisions/README.md](docs/decisions/README.md) — architecture decision
  records.

## Governance

Documentation and architecture changes are proposed through pull requests
targeting `main`. The repository owner reviews and merges. Contributors do
not merge their own pull requests or push directly to `main`.
