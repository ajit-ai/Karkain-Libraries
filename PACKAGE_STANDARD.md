# Package standard (proposed)

This document defines the conventions a library must satisfy before it is
implemented or released from this repository. It is a **proposal** for
Foundation Phase 01: no library, package manifest or `packages/` directory is
created by this document. Decisions that depend on unfinished tooling are
marked **Unresolved** and must not be treated as implemented conventions.

## 1. Repository model

A single monorepo holds multiple libraries under `packages/<library-name>/`.
Each library is independently versioned and released; there is no shared
"workspace version". Root-level documents define policy; package-level
documents define APIs and evidence.

See [ADR-0001](docs/decisions/0001-monorepo-independently-versioned-packages.md).

Proposed layout for an authorized library:

```text
packages/<library-name>/
├── README.md            # purpose, status, API summary, quick start
├── VERSION              # single source of truth for the package version
├── CHANGELOG.md         # release notes per version
├── COMPATIBILITY.md     # compiler baseline, engines, platform requirements
├── VERIFICATION.md      # evidence report: commands, gates, results
├── karkain.toml         # proposed manifest; see §4 and ADR-0005
├── src/                 # .kark source, one module per concern
├── tests/               # tests calling src/ (never a copied implementation)
├── examples/            # executable example programs
└── docs/                # package-level Markdown, RST and HTML docs
```

Rules:

- No directory is created for a candidate that has not passed classification in
  [`LIBRARY_CATALOG.md`](LIBRARY_CATALOG.md) and scheduling in
  [`ROADMAP.md`](ROADMAP.md).
- An empty `src/`, `tests/` or `examples/` directory is not a deliverable.
- A README alone does not make a library verified or production-ready.

## 2. Source requirements

- Implementation is in `.kark` wherever the verified language subset supports
  the required functionality. This repository does not introduce Rust, Go or C
  as mandatory production dependencies for a library. A documented exception
  requires an ADR and an executable justification.
- Source must state the compiler baseline and the exact language features used.
- Use the canonical subset evidenced by the framework repositories:
  `func`/`public func`, untyped parameters, `let`, `while`, `if`/`else`, arrays,
  strings, maps where supported, `assert`/`assert_eq`, comparisons and
  documented builtins. Do not assume top-level structs, logical `and`/`&&`,
  byte/bit operators or importable `std.async`/`std.gpu` unless a named gate
  demonstrates them for the chosen baseline.
- Remember array value semantics: mutating helpers return the updated value and
  callers capture it.
- Do not copy a demo from `Karkain/examples/` into `src/` and call it a library.
  Examples prove behavior, not an API.

See [ADR-0002](docs/decisions/0002-kark-source-first-and-no-mandatory-native-runtimes.md).

## 3. Versioning

- Each package has its own `VERSION` file and SemVer-style version
  (`MAJOR.MINOR.PATCH`, with explicit pre-release labels such as
  `0.1.0-dev` allowed).
- `0.x` versions are development APIs; breaking changes are allowed only with a
  changelog entry and a migration note.
- A version is immutable once tagged or published. Republishing the same
  version with different content is forbidden.
- Every version has a `CHANGELOG.md` entry describing added, changed, fixed,
  deprecated and removed behavior, plus the compiler baseline it was verified
  against.
- Repository-wide docs may refer to a package version only through the
  package's `VERSION` file, not a hard-coded duplicate.

**Unresolved:** the exact compatibility contract between package versions and
Karkain compiler versions (`v1.2.x` vs `v1.3.0 GA`) is not yet agreed. Do not
claim cross-version compatibility beyond the baseline named in
`COMPATIBILITY.md`.

## 4. Dependencies and manifests

A dependency declaration must name:

1. the dependency (`stdlib` module, another package in this repo, or an
   external repository);
2. the version or constraint;
3. the source flavor (local, git or registry, where supported);
4. the reason, and whether it is optional;
5. the platform/engine requirements.

Evidence from the compiler repository:

- `karkain.toml` is the documented project manifest and `karkain.lock` the
  lockfile (`Karkain/docs/source/tools/packages.rst`).
- `local` and `git` sources are documented; the registry is local-only and the
  package manager is Experimental (`Karkain/docs/source/status/scope.rst`).
- Some package commands remain Go-owned in v1.3.0 work
  (`Karkain/docs/audit/V1.3.0-KCC-PM-DEPS.md`).
- No `KPack` string appears in the audited compiler repository. KPack is
  outside the current v1.3.0 GA scope.

Therefore:

- This repository defines **manifest requirements**, not a new manifest
  format, and introduces no KPack dependency.
- Until the decision below is resolved, do not add a `karkain.toml` to a
  library that is not being implemented, and do not invent KPack fields or
  commands.
- Dependency cycles are forbidden. A library must declare whether it needs a
  Standard Library module, another library, an SDK or a framework, and must
  document any overlap check against [`LIBRARY_CATALOG.md`](LIBRARY_CATALOG.md).

**Resolved for the first implementation by
[ADR-0007](docs/decisions/0007-no-package-manifest-for-first-implementation.md):**
no `karkain.toml`, lockfile or aggregator manifest is added to the first library.
Dependencies are declared in package `README.md` and `COMPATIBILITY.md`. Revisit
when package-manager support is stable or a real external dependency appears.
The compiler-baseline and distribution decisions remain open.

## 5. Testing

- Tests must exercise the real `src/` implementation, compiled from the same
  source users import. The workaround recorded by the framework repositories —
  assembling a temporary program from the real module source plus test bodies —
  is acceptable only if the source is the actual file and the test calls its
  public functions. A reimplementation inside a test is a defect.
- Every library has:
  - unit tests for public functions, including boundary and invalid inputs;
  - at least one negative test that proves a deterministic failure (exit code
    or diagnostic), not just a happy path;
  - at least one executable example under `examples/` that imports or includes
    the real source;
  - a verification command that can be run from the package directory.
- State the engine used (`go`, `kcc`, or both), host platform and compiler
  version in `VERIFICATION.md`. Do not claim both-engine parity from a
  single-engine run.
- Passing tests in a framework or SDK repository do not establish compiler or
  runtime GA readiness. Report gates by name and repository.

## 6. Quality baseline

A library is **Draft** until all of the following are true:

1. `.kark` implementation exists in `src/` and its compiler baseline is named.
2. Tests exercise actual library source, not copied implementations.
3. At least one executable example exists and is run.
4. `README.md`, `COMPATIBILITY.md`, `CHANGELOG.md` and `VERIFICATION.md` exist.
5. Dependencies, platform and engine requirements are declared.
6. Error behavior is deterministic: invalid input is refused by name with a
   documented diagnostic or exit code; no silent host fallback, no silent
   no-op, no `return 0` placeholder presented as success.
7. The version and release notes are present.

A Draft library may be **Verified** only when a named executable gate confirms
items 2–6 on the declared baseline, with commands and results recorded in
`VERIFICATION.md`.

A Verified library may be **Stable** only after an owner-approved promotion
that records both-engine parity where applicable, at least one independent
consumer, and a migration/compatibility note. Neither a directory, a README,
nor a green test suite alone produces the Stable label. See
[ADR-0003](docs/decisions/0003-evidence-based-status-and-no-ga-inference.md).

## 7. Documentation

- `README.md` is Markdown and is the human entry point.
- Long-form API/status documentation uses reStructuredText under
  `docs/source/`; a standalone HTML page demonstrates the HTML convention.
- Avoid duplicating root documents: package docs link to
  [`PACKAGE_STANDARD.md`](PACKAGE_STANDARD.md) instead of copying its rules.
- Document every public function: signature, preconditions, return value,
  error behavior, determinism, engine support and a runnable example.
- Keep Markdown links relative where possible and verify them before PR.

See [ADR-0006](docs/decisions/0006-documentation-formats.md).

## 8. Release process

1. Complete the quality baseline and produce `VERIFICATION.md`.
2. Update `VERSION` and `CHANGELOG.md`.
3. Open a PR from a feature branch targeting `main`.
4. The repository owner reviews and merges. Contributors never merge their own
   PR or push directly to `main`.
5. Tag the release only after merge, using the package version.
6. Record any registry publication as a separate, explicitly authorized step;
   do not assume a public registry exists.

## 9. Open decisions register

| Decision | Status | Owner / trigger |
|---|---|---|
| Manifest format and whether to commit `karkain.toml` per package | Closed for first implementation by ADR-0007: No | Reopen only when tooling is stable or a real external dependency appears |
| Workspace/aggregator manifest for the monorepo | Closed for first implementation by ADR-0007: No | Same as above |
| Minimum compiler baseline for libraries (`v1.2.x` vs `v1.3.0 GA`) | Unresolved | Owner decision when v1.3.0 GA is released |
| Public registry / distribution channel | Unresolved | Requires an operated registry; none exists today |
| Whether any library may use a non-`.kark` implementation | Closed by default: No | Exception requires an ADR |
| KPack dependency | Closed: No | Outside current v1.3.0 GA scope |
