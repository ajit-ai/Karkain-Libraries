# ADR-0007: No package manifest for the first implementation

- **Status:** Accepted (Phase 02)
- **Date:** 2026-12-14
- **Supersedes:** ADR-0005 items 1 and 2

## Context

ADR-0005 left the manifest and workspace decisions open until a first
implementation PR could check the installed tooling. Phase 02 inspected the
installed Karkain v1.2.0 compiler and the audited compiler documentation:

- `karkain.toml` and `karkain.lock` exist, and local/git sources are documented;
- the registry is local-only and the package manager is Experimental;
- some package commands remain Go-owned in the in-progress v1.3.0 work;
- no `KPack` reference exists in the audited compiler repository.

The first library, `karkain-collections-extra`, has no external dependency. Its
module is staged by copying the real `.kark` source beside the consumer, and
tests are assembled from that real source because `karkain test` cannot resolve
imports. A manifest would add a tool dependency without providing functionality.

## Decision

1. Do not add `karkain.toml`, `karkain.lock`, a workspace manifest or any KPack
   artifact to `karkain-collections-extra` 0.1.0.
2. Declare dependencies in the package `README.md` and `COMPATIBILITY.md` using
   the five required fields (owner, version, source flavor, reason, platform).
3. Keep the monorepo without an aggregator manifest. Each package remains
   independently versioned via its `VERSION` file.
4. Revisit this decision when the package manager is no longer Experimental or
   when a library gains a real external dependency. A new ADR must supersede
   this one; do not silently add a manifest.

Items 3 and 4 of ADR-0005 (compiler baseline and distribution channel) remain
open.

## Consequences

- The first library is buildable and testable with only the compiler and a host
  C toolchain.
- Consumers stage the `.kark` source locally; no registry is assumed.
- No invented manifest fields or commands are introduced.

## Alternatives considered

- Add `karkain.toml` now: rejected because the tool is Experimental and the
  library has zero external dependencies.
- Add a monorepo workspace manifest: rejected because workspace tooling is not
  required to verify or consume the first library.
- Assume KPack: rejected by ADR-0004.

## References

- `../../PACKAGE_STANDARD.md` sections 4 and 9.
- `../../../packages/karkain-collections-extra/COMPATIBILITY.md`.
- `Karkain/docs/source/tools/packages.rst` and `status/scope.rst` (audited).
