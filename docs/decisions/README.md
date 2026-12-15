# Architecture decision records (ADRs)

This directory records structural decisions for Karkain Specialized Libraries.
An ADR is added when a decision affects repository layout, ownership, source
language, status semantics, tooling coupling or documentation formats.

| ADR | Title | Status |
|---|---|---|
| [0001](0001-monorepo-independently-versioned-packages.md) | Monorepo with independently versioned packages | Accepted (Foundation Phase 01) |
| [0002](0002-kark-source-first-and-no-mandatory-native-runtimes.md) | `.kark` first; no mandatory native runtimes | Accepted (Foundation Phase 01) |
| [0003](0003-evidence-based-status-and-no-ga-inference.md) | Evidence-based status; no GA inference from framework tests | Accepted (Foundation Phase 01) |
| [0004](0004-no-kpack-dependency.md) | No KPack dependency | Accepted (Foundation Phase 01) |
| [0005](0005-package-manifest-deferred.md) | Package manifest and workspace decisions deferred | Superseded in part by 0007; items 3–4 remain open |
| [0006](0006-documentation-formats.md) | Markdown, reStructuredText and HTML roles | Accepted (Foundation Phase 01) |
| [0007](0007-no-package-manifest-for-first-implementation.md) | No package manifest for the first implementation | Accepted (Phase 02) |

ADR-0005 is intentionally open. Do not treat an unresolved decision as an
implemented convention. Superseding an ADR requires a new ADR that references
the old one; do not silently edit history.
