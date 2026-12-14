# ADR-0006: Markdown, reStructuredText and HTML roles

- **Status:** Accepted (Foundation Phase 01)
- **Date:** 2026-12-14

## Context

The compiler repository uses Markdown at its root and Sphinx-compatible
reStructuredText under `docs/source/`, with a standalone CSS file and a
documentation theme. Adjacent SDKs use a similar RST layout. Contributors need
one convention that keeps policy documents canonical and avoids large duplicated
sections.

## Decision

- Root policy documents are Markdown: `README.md`, `ROADMAP.md`,
  `LIBRARY_CATALOG.md`, `PACKAGE_STANDARD.md`, `CONTRIBUTING.md`, ADRs and the
  audit evidence index.
- Long-form reference material is reStructuredText under `docs/source/` with a
  `toctree` in `index.rst`.
- HTML is used only for a small, standalone, dependency-free convention example
  at `docs/source/html/index.html`.
- RST/HTML pages link to canonical Markdown rather than copying it.
- No build output is committed and no build toolchain version is pinned in this
  phase.

## Consequences

- Contributors can read core policy without a docs build.
- RST pages stay compatible with the compiler repository's documentation style.
- HTML remains readable offline without a generator.
- Build tooling remains an unresolved follow-up.

## Alternatives considered

- Markdown only: simpler but diverges from the ecosystem's RST reference docs.
- Sphinx-only with generated HTML committed: rejected; introduces build output
  and an unpinned toolchain decision.

## References

- `Karkain/docs/requirements.txt`, `Karkain/docs/source/index.rst`.
- `Karkain-Application-SDK/docs/source/index.rst`.
- `../README.md`.
