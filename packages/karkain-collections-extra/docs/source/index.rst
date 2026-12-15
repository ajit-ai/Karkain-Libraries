.. _collections-extra-docs:

karkain-collections-extra
=========================

Advanced collection structures for Karkain, implemented in canonical
``.kark``. Version ``0.1.0``. Verified on Karkain v1.2.0 (Stable Build); not a
Stable/GA claim.

.. toctree::
   :maxdepth: 2

   api

The canonical package documents are Markdown at the package root:
``README.md``, ``COMPATIBILITY.md``, ``VERIFICATION.md`` and ``CHANGELOG.md``.
A standalone HTML page is at ``docs/html/index.html``.

Scope boundary
--------------

This library does not reimplement ``std.collections`` array/map helpers,
``std.generics`` persistent containers, general sorting, JSON, networking,
databases or concurrency. It adds a binary min-heap, union-find, directed graph
traversal/topological sort and an interval map.

.. code-block:: kark

   import collections_extra

   func main() {
       let heap = ce_heap_push(ce_heap_new(), 2)
       heap = ce_heap_push(heap, 1)
       println(str(ce_value(ce_heap_pop(heap))))  // 1
   }
