# Verification report — karkain-collections-extra 0.1.0

## Environment

| Item | Value |
|---|---|
| Date | 2026-12-14 |
| Host | Windows/amd64 |
| Compiler | `Karkain Compiler v1.2.0 (windows/amd64, Stable Build)` at `C:\Users\Lenovo\AppData\Local\Karkain\bin\karkain.exe` |
| C toolchain | MinGW-w64 GCC from `C:\msys64\mingw64\bin` |
| Go engine | `KARKAIN_ENGINE=go` |
| kcc engine | `KARKAIN_ENGINE=kcc`, `KARKAIN_KCC=F:\Codes\Git\Karkain\kcc.exe` |
| kcc source note | The kcc binary came from the local Karkain working tree, which contains in-progress v1.3.0 changes; results are smoke evidence only, not a v1.2.0 parity gate |

## Commands and results

### Go engine

```powershell
powershell -ExecutionPolicy Bypass -File scripts\verify.ps1
```

| Gate | Command | Result |
|---|---|---|
| Module check | `karkain check src/collections_extra.kark` | exit 0, `Check passed.` |
| Native tests | `karkain test <fresh-dir>/suite_test.kark --filter <name>` for each of 45 names, sequentially, with retry | **45/45 passed, 0 failed, 0 skipped** |
| Negative gate | `karkain test <temp>/negative_test.kark` with `assert(false)` | **exit 4** (expected) |
| Example 1 | `karkain run <staged>/01_priority_and_groups.kark` | exit 0; `components=3`, `first=1`, `second=3`, `remaining=1`, `OK` |
| Example 2 | `karkain run <staged>/02_build_order.kark` | exit 0; `step=0..4`, `visited=5`, `OK` |
| Example 3 | `karkain run <staged>/03_plan_ranges.kark` | exit 0; `[0-9:free][20-99:pro][110-999:team]`, `plan=pro`, split ranges, `OK` |

Final script output: `VERIFY: ALL GATES PASSED`.

### kcc engine (smoke)

| Gate | Command | Result |
|---|---|---|
| Module check | `KARKAIN_ENGINE=kcc KARKAIN_KCC=... karkain check src/collections_extra.kark` | exit 0, `[ok] ... parsed successfully` |
| Heap test | `karkain test <combined> --filter test_heap_pop_order` | exit 0, 1 passed |
| Union-find test | `... --filter test_uf_union_by_size` | exit 0, 1 passed |
| Graph test | `... --filter test_graph_topological_sort` | exit 0, 1 passed |
| Interval test | `... --filter test_interval_merge_overlap` | exit 0, 1 passed |
| Example 1 | `karkain run <staged>/01_priority_and_groups.kark` | exit 0, output byte-identical to Go engine |

## Test coverage by category

| Category | Tests | Representative coverage |
|---|---|---|
| Result helpers | 3 | status/value/extra, error message, failed result |
| Heap | 10 | empty peek/pop errors, single element, duplicates, negatives, ordered drain, immutability |
| Union-find | 8 | count, find, merge flag, connectivity, union by size, negative size, out-of-range, empty structure |
| Graph | 11 | size, directed/undirected edges, duplicate edge, BFS, DFS, single vertex, topological order, cycle, invalid vertex, negative size |
| Interval map | 13 | empty, get hit/miss, overlap merge, adjacency merge, overwrite, non-overlap, split removal, full removal, invalid range, values, immutability |
| **Total** | **45** | — |

All tests call the real `src/collections_extra.kark` implementation. No
implementation is duplicated inside `tests/api_tests.kark`.

## Not verified / limitations

- Full 45-test suite was not run under `kcc`; only the four named tests above.
- A single whole-suite Go run was observed to fail intermittently with
  `C compilation failed: exit status 1` and
  `The process cannot access the file ... used by another process`, consistent
  with concurrent compilation into one output executable. Sequential filtered
  runs in fresh per-test directories with retry are used by the script; this is recorded in
  [COMPATIBILITY.md](COMPATIBILITY.md).
- No Linux/macOS, WASM, GPU, NPU or quantum target was exercised.
- No package registry, lockfile or KPack command was used.

## Status decision

**Verified** under the repository quality ladder in
[`PACKAGE_STANDARD.md`](../../PACKAGE_STANDARD.md) §6: Draft requirements are
complete and a named executable gate confirms them. **Stable** is not claimed;
it requires owner-approved promotion, broader parity and an independent
consumer.
