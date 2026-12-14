# ADR-0004: No KPack dependency

- **Status:** Accepted (Foundation Phase 01)
- **Date:** 2026-12-14

## Context

The task scope states that KPack is outside the current Karkain v1.3.0 GA
scope and that no KPack command or package format may be assumed. A
repository-wide search of the audited `ajit-ai/Karkain` checkout found no
occurrence of `KPack`.

The compiler repository does document a separate, experimental package manager
with `karkain.toml`, `karkain.lock` and a local-only registry, but that is not
KPack and does not justify inventing a KPack manifest.

## Decision

This repository introduces no KPack dependency, no KPack command invocation and
no KPack package-format assumption. No document or future library may treat a
KPack tool as available unless a later ADR records located evidence and owner
approval.

## Consequences

- Package distribution design stays tool-agnostic.
- Manifest work is limited to stated requirements and unresolved decisions
  (ADR-0005).
- Advanced packaging features cannot be a prerequisite for Phase 1 libraries.

## Alternatives considered

- Designing against a presumed KPack format: rejected as unsupported.
- Depending on the experimental local registry: deferred; see ADR-0005.

## References

- `Karkain/docs/source/tools/packages.rst`.
- `Karkain/docs/audit/V1.3.0-KCC-PM-DEPS.md`.
- `../AUDIT-EVIDENCE.md` section 6.
