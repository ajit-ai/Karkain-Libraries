.. _package-standard:

Package standard (reference)
============================

The authoritative convention document is ``../../PACKAGE_STANDARD.md`` at the
repository root. It is a proposal for Foundation Phase 01, not an implemented
tooling contract.

Summary of requirements
-----------------------

* Each package owns its ``VERSION``, ``README.md``, ``CHANGELOG.md``,
  ``COMPATIBILITY.md`` and ``VERIFICATION.md``.
* Implementation is in ``.kark`` under ``src/``; tests exercise that source and
  examples execute it.
* Dependencies name the owner, version, source flavor, reason and platform.
* Errors are deterministic: invalid input is refused by name, with no silent
  fallback or placeholder success value.
* Releases are owner-approved PRs followed by a tag; contributors never merge
  their own PR or push to ``main``.

Unresolved decisions
--------------------

The following are explicitly open and must not be treated as implemented:

* the per-package manifest format and whether to commit ``karkain.toml``;
* whether the monorepo needs an aggregator manifest or workspace file;
* the minimum compiler baseline for packages;
* the public distribution channel.

The compiler repository documents ``karkain.toml`` and a local-only registry,
but the package manager is Experimental. No ``KPack`` reference was found in
the audited compiler sources, so this repository defines no KPack dependency.

For the full quality ladder, see :doc:`quality-baseline` and
``../../PACKAGE_STANDARD.md`` section 6.
