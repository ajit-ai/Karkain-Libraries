# ADR-0001: Monorepo with independently versioned packages

- **Status:** Accepted (Foundation Phase 01)
- **Date:** 2026-12-14
- **Deciders:** Repository owner (project direction), contributor proposal

## Context

The Karkain ecosystem already has many independent repositories: the compiler,
several framework repositories (`Karkain-DataFramework`, `Karkain-Actor`,
`Karkain-Concurrency`) and SDK repositories (`Karkain-Application-SDK`,
`Karkain-Web-SDK`, `Karkain-Systems-SDK`, `Karkain-Database-SDK`). Each has its
own version and release cadence.

We need a home for optional specialized libraries that supports multiple
maintainers, independent versions and shared policy without forcing a shared
release train. Package-manager support is experimental and local-only, and no
public registry exists.

## Decision

Use one monorepo with independently versioned packages under
`packages/<library-name>/`. Each package owns `VERSION`, `README.md`,
`CHANGELOG.md`, `COMPATIBILITY.md`, `VERIFICATION.md`, `src/`, `tests/`,
`examples/` and `docs/`. Shared policy stays at the repository root.

No package directory is created until its domain is classified in
`LIBRARY_CATALOG.md` and scheduled in `ROADMAP.md`.

## Consequences

- Positive: shared conventions, cross-library consistency checks and a single
  place for audit evidence; independent releases remain possible.
- Negative: owners must enforce version discipline manually; a monorepo PR can
  touch multiple packages, so scope discipline is required.
- Neutral: distribution mechanics remain unresolved (ADR-0005).

## Alternatives considered

- One repository per library: matches existing ecosystem style but multiplies
  policy docs, CI and evidence tracking for small libraries.
- Single shared version: simpler but couples unrelated release lifecycles.
- Deferring all structure until a public registry exists: blocks foundational
  work on unfinished tooling.

## References

- `Karkain/docs/source/tools/packages.rst` — local-only registry, lockfile.
- `Karkain/docs/source/status/scope.rst` — package manager Experimental.
- `../AUDIT-EVIDENCE.md` section 6.
