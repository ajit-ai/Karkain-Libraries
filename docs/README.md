# Documentation structure and conventions

This directory holds the initial documentation structure for Karkain Specialized
Libraries. Root policy documents stay Markdown; long-form reference material is
reStructuredText (RST); HTML is used for a small standalone convention example.
Root documents are the canonical source for policy — RST/HTML pages link to
them instead of copying them.

## Layout

```text
docs/
├── README.md                 # this file: conventions and structure
├── AUDIT-EVIDENCE.md         # located evidence behind every audit claim
├── decisions/
│   ├── README.md             # ADR index
│   └── 000N-*.md             # architecture decision records
└── source/
    ├── index.rst             # RST documentation root
    ├── architecture.rst
    ├── library-catalog.rst
    ├── package-standard.rst
    ├── quality-baseline.rst
    ├── status.rst
    ├── roadmap.rst
    ├── conventions.rst       # detailed RST/Markdown/HTML authoring rules
    └── html/
        └── index.html        # standalone HTML convention example
```

## Format responsibilities

| Format | Used for | Canonical location |
|---|---|---|
| Markdown | project introduction, roadmap, catalogue, package standard, contributing, ADRs, evidence index | repository root and `docs/` |
| reStructuredText | long-form API/status/reference docs, toctree navigation | `docs/source/` |
| HTML | standalone, dependency-free documentation page and markup convention example | `docs/source/html/` |

The compiler repository documents a Sphinx + `sphinx-rtd-theme` build for its
own docs. This repository adopts compatible RST syntax but does **not** yet
pin a build toolchain or claim a working HTML build. Build tooling is an
unresolved decision; do not add generated output to the repository.

## RST conventions

- Use the heading hierarchy consistently: `=` for document title, `-` for
  sections, `~` for subsections. Do not skip levels.
- Start each reference page with a label (`.. _page-name:`) where cross-links
  are useful.
- Use `.. toctree::` only in `index.rst`; child pages are reached from it.
- Use `.. code-block:: kark` for Karkain source, `text` for console output and
  `console` for command examples.
- Use definitions or `.. list-table::` for structured status/classification
  data; avoid wide tables that are hard to read.
- Use literal markup (double backticks) for module names, file paths and
  commands: ``std.numerics``, ``packages/<name>/src``, ``karkain check``.
- Reuse the shared status labels defined in `status.rst` and `../README.md`.
  Do not introduce per-page status vocabulary.
- Link to Markdown policy documents with relative GitHub-style links where
  possible; if a build cannot resolve Markdown, state the canonical path in
  text rather than duplicating the content.

## HTML conventions

- HTML files are standalone and dependency-free: no CDN scripts, fonts or
  stylesheets, and no required build step to read them.
- Use semantic elements (`header`, `nav`, `main`, `section`, `footer`) and a
  single `<h1>` per page.
- Keep inline CSS minimal and local; do not copy another project's branding.
- Link back to the Markdown policy documents and the RST index.
- Treat HTML pages as documentation surfaces, not generated artifacts. Never
  commit a generated build directory.

## Validation before a PR

- Verify relative links from the file that contains them.
- Check heading underlines in RST match or exceed title length.
- Confirm status labels and classifications match `AUDIT-EVIDENCE.md` and
  `LIBRARY_CATALOG.md`.
- Confirm no generated files, empty library directories or implementation code
  were introduced.
- Record what was and was not verified in the PR description.
