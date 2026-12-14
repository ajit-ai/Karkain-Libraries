.. _roadmap:

Roadmap (reference)
===================

The authoritative roadmap is ``../../ROADMAP.md`` at the repository root. This
page is a compact index; sequencing decisions belong there.

.. list-table::
   :header-rows: 1
   :widths: 14 46 40

   * - Phase
     - Goal
     - Boundary
   * - 0
     - Foundation architecture, audit, ADRs, documentation
     - Current phase; no implementation
   * - 1
     - ``karkain-collections-extra`` and ``karkain-csv``
     - Smallest useful set; no SDK/framework duplication
   * - 2
     - Statistics and bounded advanced linear algebra
     - Build on ``std.numerics``
   * - 3
     - Prerequisite research for security libraries
     - No crypto library before RNG/byte feasibility
   * - 4
     - Scientific computing, coordinated with the existing repo
     - One owner for numerical kernels

Tensor computing, machine learning, quantum computing, multimedia, compression
and regex/tokenization remain long-term and ``Deferred`` in the catalogue.

Each phase ends with a verification report and a classification review. An
authorized new slice requires an evidence change in ``docs/AUDIT-EVIDENCE.md``
or an owner decision.
