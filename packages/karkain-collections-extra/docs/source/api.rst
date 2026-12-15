.. _collections-extra-api:

API reference
=============

Every fallible function returns a result array. ``ce_ok`` returns ``1`` on
success and ``0`` on failure; ``ce_value`` returns the value or error message;
``ce_extra`` returns a third element where present.

Result helpers
--------------

.. list-table::
   :header-rows: 1
   :widths: 38 62

   * - Function
     - Description
   * - ``ce_result(status, value)``
     - Build a two-element result.
   * - ``ce_result3(status, value, extra)``
     - Build a three-element result.
   * - ``ce_ok(result)``
     - Success flag (``1`` / ``0``).
   * - ``ce_value(result)``
     - Value or error message.
   * - ``ce_extra(result)``
     - Third element of a three-element result.
   * - ``ce_error_message(result)``
     - Message on failure, ``"not an error"`` otherwise.

Binary min-heap
---------------

Representation: flat array of integers. Callers capture the value returned by
mutating functions because arrays are values.

.. list-table::
   :header-rows: 1
   :widths: 40 60

   * - Function
     - Result / behavior
   * - ``ce_heap_new()``
     - Empty heap.
   * - ``ce_heap_size(heap)`` / ``ce_heap_is_empty(heap)``
     - Integer count / ``1`` or ``0``.
   * - ``ce_heap_push(heap, value)``
     - New heap with ``value`` inserted.
   * - ``ce_heap_peek(heap)``
     - ``[1, min]`` or ``[0, "empty heap"]``.
   * - ``ce_heap_pop(heap)``
     - ``[1, min, new heap]`` or ``[0, "empty heap", original]``.
   * - ``ce_heap_from_array(values)``
     - Heap built by repeated insertion.
   * - ``ce_heap_to_sorted(heap)``
     - Ascending drain of a heap copy; not a general sort API.

Union-find
----------

Representation: parent array; a root stores ``-size``.

.. list-table::
   :header-rows: 1
   :widths: 44 56

   * - Function
     - Result / behavior
   * - ``ce_uf_new(n)``
     - ``[1, structure]`` or ``[0, "negative element count"]``.
   * - ``ce_uf_size(uf)`` / ``ce_uf_count(uf)``
     - Element count / component count.
   * - ``ce_uf_find(uf, x)``
     - ``[1, root]`` or ``[0, "index out of range"]``.
   * - ``ce_uf_union(uf, a, b)``
     - ``[1, structure, merged]``; ``merged`` is ``1`` only when two components joined.
   * - ``ce_uf_connected(uf, a, b)``
     - ``[1, 1|0]`` or an out-of-range error.

Directed graph
--------------

Representation: ``[vertexCount, adjacency0, ..., adjacencyN]``.

.. list-table::
   :header-rows: 1
   :widths: 46 54

   * - Function
     - Result / behavior
   * - ``ce_graph_new(n)``
     - ``[1, graph]`` or ``[0, "negative vertex count"]``.
   * - ``ce_graph_size(graph)``
     - Vertex count.
   * - ``ce_graph_add_edge(g, u, v)``
     - Adds ``u -> v``; rejects out-of-range vertices.
   * - ``ce_graph_add_undirected(g, u, v)``
     - Adds both directions.
   * - ``ce_graph_neighbors(g, v)`` / ``ce_graph_has_edge(g, u, v)``
     - Result array with adjacency / presence flag.
   * - ``ce_graph_bfs(g, start)`` / ``ce_graph_dfs(g, start)``
     - ``[1, visit order]`` or an out-of-range error.
   * - ``ce_graph_topological_sort(g)``
     - ``[1, order]`` or ``[0, "cycle detected"]``.

Interval map
------------

Representation: flat triples ``[lo, hi, value, ...]`` sorted by ``lo``. Values
are strings. Overlapping **or adjacent** intervals merge and the inserted value
wins.

.. list-table::
   :header-rows: 1
   :widths: 44 56

   * - Function
     - Result / behavior
   * - ``ce_interval_new()`` / ``ce_interval_count(map)``
     - Empty map / number of intervals.
   * - ``ce_interval_set(map, lo, hi, value)``
     - ``[1, new map]`` or ``[0, "invalid interval"]`` when ``lo > hi``.
   * - ``ce_interval_get(map, point)``
     - ``[1, value, found]`` where ``found`` is ``1`` or ``0``.
   * - ``ce_interval_remove(map, lo, hi)``
     - ``[1, new map]``, splitting intervals when needed.
   * - ``ce_interval_values(map)`` / ``ce_interval_describe(map)``
     - Value array / ``"[lo-hi:value]..."`` string.

Error handling and determinism
------------------------------

All errors are returned as ``[0, message, ...]``. No function throws, shells
out, or silently returns a placeholder success value. Operations are
deterministic: traversal order follows adjacency order, interval storage is
sorted by ``lo``, and no host-dependent random or time source is used.

See ``../VERIFICATION.md`` for 45 Go-engine tests and four ``kcc`` smoke tests.
