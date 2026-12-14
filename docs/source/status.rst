.. _status:

Status vocabulary
=================

Every capability claim in this repository uses one of four labels. The same
labels are used in ``../../README.md``, ``../../LIBRARY_CATALOG.md`` and
``docs/AUDIT-EVIDENCE.md``.

.. list-table::
   :header-rows: 1
   :widths: 16 84

   * - Label
     - Meaning
   * - ``Verified``
     - Implemented and exercised by an identified executable gate.
   * - ``Partial``
     - Present but incompletely verified: source only, one engine, host-bound,
       undocumented or contradicted by other docs.
   * - ``Planned``
     - Designed or proposed; no implementation in the audited source.
   * - ``Absent``
     - Missing or unsupported in the audited source.

Rules
-----

* A label names its evidence source: repository, file path, module, API and
  gate where available.
* Source presence is never upgraded to a capability verdict by this document.
* A framework marked ``VERIFIED`` against Karkain ``v1.2.0`` is evidence about
  that framework, not proof of compiler or runtime GA readiness.
* The Karkain compiler repository contains v1.3.0 GA work in progress; this
  project does not assume a released GA compiler.

Audit limitations are recorded at the end of ``docs/AUDIT-EVIDENCE.md``.
