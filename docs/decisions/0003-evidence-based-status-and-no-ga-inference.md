# ADR-0003: Evidence-based status; no GA inference from framework tests

- **Status:** Accepted (Foundation Phase 01)
- **Date:** 2026-12-14

## Context

Upstream documentation uses careful status vocabularies, but some pages conflict
(`stdlib/index.rst` vs `stdlib/not-implemented.rst`), some gates are recorded as
known-red, and some capabilities are source-only or unit-only. Framework
repositories label themselves `VERIFIED` against the Karkain `v1.2.0` tag, while
the compiler repository records v1.3.0 GA slices as in-tree work with temporary
Go adapters still present.

A green framework test is evidence about that framework under its stated
baseline. It is not evidence of compiler or runtime GA readiness.

## Decision

Use four labels everywhere: **Verified**, **Partial**, **Planned**, **Absent**.
Every label names located evidence. Source presence, a README, a directory or a
test file cannot upgrade a capability to Verified. Compiler/runtime GA readiness
is never inferred from framework or SDK tests.

Production readiness for a library requires: Draft baseline complete, a named
executable gate, and owner-approved promotion with parity and compatibility
evidence.

## Consequences

- Deferred domains stay Deferred until a gate or compiler change provides new
  evidence.
- Reports must record failures and limitations, not only successes.
- Documentation changes that promote a status require evidence links.

## Alternatives considered

- Reusing upstream labels verbatim: rejected because they differ across docs.
- Treating any passing test as proof of readiness: rejected as unsound.

## References

- `Karkain/docs/source/status/index.rst`, `status/scope.rst`,
  `status/compatibility.rst`.
- `Karkain/docs/audit/KARKAIN-STDLIB-CAPABILITY-MATRIX.rst`,
  `KARKAIN-AI-READINESS.rst`.
- `../../PACKAGE_STANDARD.md` sections 5–6.
