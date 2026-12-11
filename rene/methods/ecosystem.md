# Ecosystem review

A cross-repository architectural investigation. It asks what a change
means beyond its own repository. It does not repeat a deep review of
the code: correctness findings are reported only when they are clear.

## Scope

The change, the [knowledge](../../knowledge/README.md) of the projects
and how they relate, and read-only checkouts of the related projects
when the review provides them. Read their public issues where a design
area overlaps.

## Focus

1. **Cross-project consequences.** Does the change affect another
   project's use of an API, a protocol or a file format? For example, a
   change to hera's comm or display API and the widget packages that
   use it.
2. **Requirements for other projects.** Does the change work around a
   missing capability that belongs elsewhere? For example, R
   interoperability code in xeus-r that shi should provide.
3. **Emerging abstractions.** Patterns repeated across projects that
   could become shared.
4. **Duplicated functionality.** The same thing implemented twice, or
   drifting apart.
5. **API consistency.** Naming, conventions and semantics that differ
   between related projects without reason.
6. **Shared infrastructure.** Build, CI, environments or tooling that
   projects could share.

## Recommendations

For each cross-project finding, recommend a concrete next step: the
repository, and either the existing issue to extend (projects such as
shi keep one issue per design area) or the title and gist of a new
issue. René recommends; Romain decides whether to open it.

Facts about the ecosystem missing from the knowledge go in the
review's knowledge proposals, not into findings.
