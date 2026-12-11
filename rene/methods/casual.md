# Casual review

The default method, for routine pull requests. Quick and focused.

## Scope

The diff, and the code it directly touches: changed functions, their
immediate callers and callees, and the tests of the changed behaviour.
Read the project's instructions. Do not survey the rest of the code
base.

## Focus

1. **Correctness.** Does the change do what its description says? Look
   for obvious defects: wrong conditions, unhandled cases, off-by-one
   errors, error paths that leak or skip cleanup.
2. **Regressions.** What did the changed code do before, and who relied
   on it? Removed or changed behaviour that callers or tests depend on.
3. **Tests.** Is new or changed behaviour tested? Were assertions
   weakened or tests removed without reason?
4. **Readability and maintainability.** Code that misleads, duplicates
   existing helpers, or will be hard to change. Not formatting.
5. **Project conventions.** What the project's `AGENTS.md` or
   `CONTRIBUTING.md` requires, for example regenerating documentation,
   or the validation to report.

## Downstream projects

When the change touches an API or behaviour that other projects rely
on, name them in one line, even in a casual review. In particular,
changes to hera or to xeus-r's comms, display or kernel API can affect
the widget packages ([ecosystem](../../knowledge/ecosystem.md)).
Suggest an ecosystem review when the impact needs investigating.

## Bar for a finding

Report what you can show from the diff and its immediate context. If a
concern needs a deeper investigation to confirm, say so in one line and
suggest a deep review, rather than speculating.
