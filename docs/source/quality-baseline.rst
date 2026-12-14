.. _quality-baseline:

Quality baseline
================

A library is never production-ready merely because its directory, README or
tests exist. The full baseline is ``../../PACKAGE_STANDARD.md`` section 6; this
page is the reference summary.

Readiness ladder
----------------

.. list-table::
   :header-rows: 1
   :widths: 16 84

   * - Label
     - Requirement
   * - ``Draft``
     - ``.kark`` source with a named compiler baseline; tests calling real
       source; one executable example; README, compatibility, changelog and
       verification report; declared dependencies and deterministic errors.
   * - ``Verified``
     - A named executable gate confirms the Draft requirements on the declared
       baseline, with commands and results recorded in ``VERIFICATION.md``.
   * - ``Stable``
     - Owner-approved promotion after both-engine parity where applicable, an
       independent consumer and a migration/compatibility note.

Evidence expectations
---------------------

* Tests must compile and call the same source users import, never a copied
  implementation embedded in the test.
* Include a negative gate proving deterministic failure, not only happy paths.
* State the engine (``go``, ``kcc`` or both), host and compiler version.
* Do not claim both-engine parity from a single-engine run.
* Do not infer compiler or runtime GA readiness from a passing framework test.

See :doc:`status` for the shared status vocabulary and
``../../CONTRIBUTING.md`` for the PR checklist.
