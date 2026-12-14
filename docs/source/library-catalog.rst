.. _library-catalog:

Library catalog (reference)
===========================

The authoritative, evidence-linked catalogue is ``../../LIBRARY_CATALOG.md`` at
the repository root. This page summarizes how to read it. Do not treat every
candidate domain as approved: each row is classified into exactly one of five
owners.

.. list-table::
   :header-rows: 1
   :widths: 24 76

   * - Classification
     - Meaning
   * - ``Standard Library``
     - Everyday functionality that stays in the compiler repository.
   * - ``Specialized Library``
     - Optional, advanced functionality justified by a real gap.
   * - ``Existing Framework``
     - Already implemented in an independent framework repository.
   * - ``Existing SDK``
     - Already owned by an SDK repository.
   * - ``Deferred``
     - Requires further research or a compiler/runtime prerequisite.

First authorized candidates
---------------------------

The smallest useful initial set is defined in ``../../ROADMAP.md``:

* ``karkain-collections-extra`` — advanced structures not covered by
  ``std.collections`` or ``std.generics``.
* ``karkain-csv`` — deterministic CSV parsing and serialization, absent from
  ``std.json`` and the audited Standard Library.

Long-term rows (tensor computing, machine learning, quantum computing,
multimedia, compression, advanced cryptography) remain ``Deferred``. They must
not get placeholder directories.

Every classification is backed by a located source in
``docs/AUDIT-EVIDENCE.md``. Status labels are defined in :doc:`status`.
