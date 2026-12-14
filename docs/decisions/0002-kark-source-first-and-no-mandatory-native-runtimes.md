# ADR-0002: `.kark` first; no mandatory native runtimes

- **Status:** Accepted (Foundation Phase 01)
- **Date:** 2026-12-14

## Context

The compiler itself is Go-built for its front end, and some repository tooling
uses PowerShell, but published framework repositories demonstrate that useful
libraries can be written in canonical `.kark` and verified with the real
compiler. The task boundaries prohibit introducing Rust, Go or C as mandatory
production dependencies for specialized libraries.

The verified subset has real limits: arrays are values, top-level structs are
unavailable in the framework baseline, no logical `and`/`&&`, no byte/bit
operators, and `karkain test` cannot resolve `import`.

## Decision

Every library implementation uses `.kark` wherever the verified language subset
supports the needed functionality. No library may require Rust, Go or C at
production runtime. An exception requires a new ADR with an executable
justification, not a README claim.

Tests may use shell scripts as orchestration only; they must compile and call
the real `.kark` source. A copied implementation inside a test is not evidence.

## Consequences

- Libraries stay portable across the documented engine paths.
- Some advanced domains (compression, advanced crypto, byte codecs, tensor
  kernels) remain Deferred until the language or runtime supports them.
- Framework workaround for `karkain test` (temporary assembly of real source
  plus test bodies) is permitted if the source file is the one users import.

## Alternatives considered

- Implement advanced libraries in Go/C and wrap them: rejected as a mandatory
  native dependency and contrary to the audited subset.
- Wait for full v1.3.0 GA native stdlib support: rejected as blocking; the
  current baseline already supports the first candidate libraries.

## References

- `Karkain-DataFramework/COMPATIBILITY.md`, `Karkain-Actor/COMPATIBILITY.md`,
  `Karkain-Concurrency/COMPATIBILITY.md`.
- `Karkain/docs/audit/KARKAIN-AI-READINESS.rst`.
- `../AUDIT-EVIDENCE.md` sections 2 and 4.
