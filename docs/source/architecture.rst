.. _architecture:

Repository architecture
=======================

The recommended initial architecture is a monorepo with independently versioned
packages. Each library owns its version, ``.kark`` source, tests, examples,
documentation and release notes under ``packages/<library-name>/``. Root-level
documents define shared policy.

.. code-block:: text

   Karkain-Libraries/
   ├── README.md, ROADMAP.md, LIBRARY_CATALOG.md,
   │   PACKAGE_STANDARD.md, CONTRIBUTING.md
   ├── docs/
   │   ├── AUDIT-EVIDENCE.md
   │   ├── decisions/
   │   └── source/
   └── packages/                # proposed only; not created in Phase 01
       └── <library-name>/
           ├── VERSION, README.md, CHANGELOG.md,
           │   COMPATIBILITY.md, VERIFICATION.md
           ├── src/
           ├── tests/
           ├── examples/
           └── docs/

Design constraints
------------------

* No placeholder library directories.
* No Rust, Go or C as a mandatory production dependency for a library.
* No KPack dependency and no assumption that KPack commands exist.
* No dependency on an unfinished package manager; manifest decisions are
  explicitly unresolved.
* Implementation in ``.kark`` wherever the verified language subset supports
  the required functionality.

Decision records
----------------

The rationale is recorded in ``docs/decisions/``:

* ADR-0001 — monorepo with independently versioned packages.
* ADR-0002 — ``.kark`` first, no mandatory native runtimes.
* ADR-0003 — evidence-based status, no GA inference from framework tests.
* ADR-0004 — no KPack dependency.
* ADR-0005 — package manifest deferred.
* ADR-0006 — documentation formats.

See ``../../LIBRARY_CATALOG.md`` for ownership decisions and
``../../ROADMAP.md`` for sequencing.
