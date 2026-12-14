.. _conventions:

Authoring conventions
=====================

Format responsibilities and the validation checklist are defined in
``docs/README.md``. This page records the RST authoring details used in
``docs/source/``.

Headings
--------

Use ``=`` for the page title, ``-`` for sections and ``~`` for subsections.
Underlines must be at least as long as the title text.

Code blocks
-----------

.. code-block:: kark

   public func example(x) {
       return x + 1
   }

.. code-block:: console

   karkain check src/example.kark

Use ``text`` for raw output and ``console`` for commands. Do not use unlabeled
literal blocks for executable code.

Paths and names
---------------

Write paths and identifiers as literals: ``stdlib/numerics/numerics.kark``,
``std.numerics``, ``packages/<library-name>/src``. Link to canonical Markdown
policy documents by relative path rather than copying their sections.

Status text
-----------

Use the four labels from :doc:`status`. Avoid synonyms such as "done",
"complete" or "production-ready" unless a promotion decision is recorded.

HTML convention example
-----------------------

A dependency-free HTML page demonstrating the markup convention is at
``docs/source/html/index.html``. It is documentation, not a build artifact;
never commit generated HTML output.
