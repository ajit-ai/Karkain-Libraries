# karkain-collections-extra

Advanced collection structures for Karkain, implemented entirely in `.kark`.

> **Status: Verified** — 45 native API tests pass on Karkain v1.2.0 (Go engine);
> module check and four representative tests also pass on the self-hosted `kcc`
> engine. Three examples execute successfully on both engines. This is not a
> Stable/GA claim; see [COMPATIBILITY.md](COMPATIBILITY.md) and
> [VERIFICATION.md](VERIFICATION.md).

## Why this library

The Karkain Standard Library already provides `std.collections` array/map
helpers and `std.generics` persistent stack, queue, deque and set. This library
adds structures that are absent from those modules and from the audited
framework/SDK repositories:

- a binary min-heap with explicit success/error results;
- union-find (disjoint-set) with union by size;
- a directed graph with adjacency, BFS, DFS and topological sort;
- an interval map with overlapping/adjacent merge, split and lookup.

It does **not** reimplement basic collections, general sorting, JSON, HTTP,
database or concurrency features.

## Version and baseline

- Library version: `0.1.0` (see [VERSION](VERSION)).
- Minimum compiler: Karkain v1.2.0 (Stable Build).
- No v1.3.0-only feature is used.
- No external package, framework or SDK dependency.

## Public API

Import the module as `collections_extra` (place `src/collections_extra.kark`
beside the consumer, or run the examples from a staged directory). Framework
style exports make calls available unqualified.

### Result convention

Every fallible API returns a result array:

| Shape | Meaning |
|---|---|
| `[1, value]` | success |
| `[0, message]` | failure |
| `[1, value, extra]` | success with a second value (new structure or found flag) |

Helpers: `ce_ok`, `ce_value`, `ce_extra`, `ce_error_message`.

### Binary min-heap

| Function | Returns |
|---|---|
| `ce_heap_new()` | empty heap |
| `ce_heap_size(heap)`, `ce_heap_is_empty(heap)` | integer |
| `ce_heap_push(heap, value)` | new heap (input unchanged) |
| `ce_heap_peek(heap)` | `[1, min]` or `[0, "empty heap"]` |
| `ce_heap_pop(heap)` | `[1, min, new heap]` or `[0, "empty heap", original]` |
| `ce_heap_from_array(values)` | heap built by insertion |
| `ce_heap_to_sorted(heap)` | ascending drain of a heap copy |

### Union-find

Representation: parent array; a root has a negative value equal to `-size`.

| Function | Returns |
|---|---|
| `ce_uf_new(n)` | `[1, structure]` or `[0, "negative element count"]` |
| `ce_uf_size(uf)`, `ce_uf_count(uf)` | integer |
| `ce_uf_find(uf, x)` | `[1, root]` or `[0, "index out of range"]` |
| `ce_uf_union(uf, a, b)` | `[1, structure, merged]` or `[0, message, original]` |
| `ce_uf_connected(uf, a, b)` | `[1, 1\|0]` or `[0, message]` |

### Directed graph

Representation: `[vertexCount, adjacency0, ...]`.

| Function | Returns |
|---|---|
| `ce_graph_new(n)` | `[1, graph]` or `[0, "negative vertex count"]` |
| `ce_graph_size(graph)` | integer |
| `ce_graph_add_edge(g, u, v)` | `[1, new graph]` or `[0, "vertex out of range"]` |
| `ce_graph_add_undirected(g, u, v)` | same, adding both directions |
| `ce_graph_neighbors(g, v)`, `ce_graph_has_edge(g, u, v)` | result array |
| `ce_graph_bfs(g, start)`, `ce_graph_dfs(g, start)` | `[1, visit order]` or error |
| `ce_graph_topological_sort(g)` | `[1, order]` or `[0, "cycle detected"]` |

### Interval map

Representation: flat triples `[lo, hi, value, ...]` sorted by `lo`; values are
strings. Overlapping **or adjacent** intervals merge and the new value wins.

| Function | Returns |
|---|---|
| `ce_interval_new()`, `ce_interval_count(map)` | structure / integer |
| `ce_interval_set(map, lo, hi, value)` | `[1, new map]` or `[0, "invalid interval"]` |
| `ce_interval_get(map, point)` | `[1, value, found]` where `found` is `1` or `0` |
| `ce_interval_remove(map, lo, hi)` | `[1, new map]` or `[0, "invalid interval"]` |
| `ce_interval_values(map)`, `ce_interval_describe(map)` | array / string |

## Quick start

```bash
powershell -ExecutionPolicy Bypass -File scripts\verify.ps1
```

The script checks the module, runs all 45 native tests, verifies a negative
gate (exit code 4) and executes all three examples.

Manual example run:

```bash
copy src\collections_extra.kark <temp>\collections_extra.kark
copy examples\02_build_order.kark <temp>\02_build_order.kark
karkain run <temp>\02_build_order.kark
```

Because `karkain test` cannot resolve imports, tests are assembled from the
real module source plus `tests/api_tests.kark` in a temporary file. No
implementation is copied into the tests.

## Documentation

- [RST API reference](docs/source/api.rst)
- [HTML documentation](docs/html/index.html)
- [Compatibility](COMPATIBILITY.md)
- [Verification evidence](VERIFICATION.md)
- [Changelog](CHANGELOG.md)
- Repository policy: [PACKAGE_STANDARD.md](../../PACKAGE_STANDARD.md)
