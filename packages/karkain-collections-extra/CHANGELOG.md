# Changelog

## 0.1.0 — 2026-12-14

First vertical slice of `karkain-collections-extra`.

### Added

- Binary min-heap: `ce_heap_new`, `ce_heap_size`, `ce_heap_is_empty`,
  `ce_heap_push`, `ce_heap_peek`, `ce_heap_pop`, `ce_heap_from_array`,
  `ce_heap_to_sorted`.
- Union-find: `ce_uf_new`, `ce_uf_size`, `ce_uf_count`, `ce_uf_find`,
  `ce_uf_union`, `ce_uf_connected`.
- Directed graph: `ce_graph_new`, `ce_graph_size`, `ce_graph_add_edge`,
  `ce_graph_add_undirected`, `ce_graph_neighbors`, `ce_graph_has_edge`,
  `ce_graph_bfs`, `ce_graph_dfs`, `ce_graph_topological_sort`.
- Interval map: `ce_interval_new`, `ce_interval_count`, `ce_interval_set`,
  `ce_interval_get`, `ce_interval_remove`, `ce_interval_values`,
  `ce_interval_describe`.
- Result helpers: `ce_result`, `ce_result3`, `ce_ok`, `ce_value`, `ce_extra`,
  `ce_error_message`.
- 45 native `.kark` API tests, three executable examples, RST and HTML
  documentation, and `scripts/verify.ps1`.

### Verified against

Karkain Compiler v1.2.0 (windows/amd64, Stable Build), Go engine full suite and
`kcc` smoke checks. See [VERIFICATION.md](VERIFICATION.md).

### Known limitations

- Interval values are strings; numeric values are not typed separately.
- Interval insertion merges adjacent intervals (gap of one is bridged).
- `karkain test` cannot resolve imports; tests are assembled from real source.
- The native test driver can transiently race when compiling many tests in one
  process; the verification script runs each test with `--filter`.

No API removals or migrations in this release.
