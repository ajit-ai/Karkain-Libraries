# Contributing

Thank you for helping build the Karkain Specialized Libraries ecosystem. This
phase is documentation-only; implementation contributions must follow the
classification and quality rules below before code is accepted.

## Before you start

1. Read [`README.md`](README.md), [`LIBRARY_CATALOG.md`](LIBRARY_CATALOG.md),
   [`PACKAGE_STANDARD.md`](PACKAGE_STANDARD.md) and
   [`ROADMAP.md`](ROADMAP.md).
2. Check whether your idea is already owned by the Karkain Standard Library, an
   existing framework or an existing SDK. Evidence and paths are in
   [`docs/AUDIT-EVIDENCE.md`](docs/AUDIT-EVIDENCE.md).
3. If the domain is **Deferred** in the catalogue, open an issue with the new
   evidence first. Do not open a PR with a placeholder directory.
4. For a structural change, add an architecture decision record under
   [`docs/decisions/`](docs/decisions/README.md).

## Ground rules

- Inspect the relevant repositories before making claims. Cite the actual
  repository, file path, module, API and gate.
- Do not modify the Karkain compiler, Standard Library, frameworks or SDKs in
  this repository's work.
- Do not introduce Rust, Go or C as a mandatory production dependency for a
  library.
- Do not add a KPack dependency or assume KPack commands/package format.
- Do not push directly to `main`. Work on a feature branch and open a PR
  targeting `main`.
- The repository owner reviews and merges PRs. Never merge your own PR.

## Documentation contributions

- Keep Markdown links relative and working.
- Use the shared status labels (**Verified**, **Partial**, **Planned**,
  **Absent**) from [`README.md`](README.md); do not invent new ones.
- Keep long-form docs in reStructuredText under `docs/source/` and follow the
  conventions in [`docs/README.md`](docs/README.md).
- Do not copy large sections between root documents; link instead.
- Record contradictions and limitations honestly rather than silently
  smoothing them over.
- Run a formatting/link check before opening the PR and describe the result.

## Implementation contributions (later phases)

An implementation PR is accepted only when the library is authorized in the
catalogue and roadmap and satisfies the full quality baseline in
[`PACKAGE_STANDARD.md`](PACKAGE_STANDARD.md) §6:

- `.kark` implementation under `src/`, with a named compiler baseline.
- Tests that call the real source, never a copied implementation in the test.
- At least one executable example that uses the real source.
- `README.md`, `COMPATIBILITY.md`, `CHANGELOG.md` and `VERIFICATION.md`.
- Declared dependencies, platform and engine requirements.
- Deterministic error behavior: invalid input refused by name, no silent
  fallback or placeholder success value.
- Version and release notes.

A library is not production-ready because its directory, README or tests exist.
Production readiness requires a named executable gate and owner-approved
promotion.

## Verification report expectations

`VERIFICATION.md` should list:

- repository, revision and compiler version used;
- host platform and engine (`go`, `kcc`, or both);
- exact commands run;
- positive gates and a negative/deterministic-failure gate;
- results, including anything that failed or could not be run;
- known limitations and unresolved decisions.

Do not infer compiler or runtime GA readiness from a passing framework test.
Report such a result as evidence about that framework against its own baseline.

## PR checklist

- [ ] Scope matches an authorized catalogue classification and roadmap phase.
- [ ] No unrelated files, generated artifacts or implementation code in a
      documentation PR.
- [ ] Links and paths verified.
- [ ] Status labels consistent with `docs/AUDIT-EVIDENCE.md`.
- [ ] Markdown/RST/HTML conventions followed.
- [ ] New decisions recorded as ADRs.
- [ ] PR targets `main`; no self-merge; no direct push to `main`.
