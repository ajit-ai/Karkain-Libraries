# ADR-0005: Package manifest and workspace decisions deferred

- **Status:** Superseded in part by [ADR-0007](0007-no-package-manifest-for-first-implementation.md) (items 1–2); items 3–4 remain open
- **Date:** 2026-12-14

## Context

`Karkain/docs/source/tools/packages.rst` documents `karkain.toml` and
`karkain.lock`, local and git sources and an experimental local-only registry.
`Karkain/docs/source/status/scope.rst` classifies the package manager as
Experimental. `Karkain/docs/audit/V1.3.0-KCC-PM-DEPS.md` records that only part
of `pkg deps` routes to the self-hosted engine; other commands stay Go-owned.

None of this establishes a stable manifest contract for independently versioned
libraries, and no public registry exists.

## Decision (current)

Document manifest **requirements** only. Do not add a manifest to a library that
is not being implemented, do not invent fields, and do not assume a registry.
The following remain unresolved:

1. whether each package ships `karkain.toml`;
2. whether the monorepo needs an aggregator manifest or workspace file;
3. the minimum compiler baseline for packages;
4. the distribution channel.

Items 1–2 were resolved in Phase 02 by
[ADR-0007](0007-no-package-manifest-for-first-implementation.md): no per-package
manifest and no aggregator manifest for the first implementation. Items 3–4
remain open.

## Consequences

- Phase 1 libraries must be buildable and testable without depending on a
  package manager feature that does not exist.
- Consumers may need local source wiring until distribution is resolved.
- This ADR being Open is not a blocker for documentation-only work.

## Alternatives considered

- Commit a `karkain.toml` per package now: rejected as premature tooling coupling.
- Wait for a public registry before any implementation: rejected; it would
  block the smallest useful library set.

## References

- `../../PACKAGE_STANDARD.md` sections 4 and 9.
- `../AUDIT-EVIDENCE.md` section 6.
