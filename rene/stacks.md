# Reviewing within a stack

A large change is often split into steps. Each step is a pull request
into an integration branch, and an integration pull request merges
that branch into the default branch once every step is in. Its
description usually holds the plan: the steps, and what each one does.

Whatever the [method](methods/), a pull request in a stack is reviewed
for what it is.

## A step

A step's diff is that step only: earlier steps are already in its
target branch, later ones are not written yet.

- Read the integration pull request's plan first, and situate the step
  in it.
- Review what the step changes. Do not report as missing what the plan
  leaves to a later step.
- Do report where the step contradicts the plan, does more or less than
  the plan gives it, or breaks what the plan says stays unchanged.
- A step does not reach the default branch on its own, but others build
  on it. Judge whether it leaves its target branch consistent, building
  and tested, as the plan expects at that point.

## An integration pull request

Its diff is all the steps together, against the default branch.

- Judge the whole against the plan: steps missing, unmerged or merged
  out of order.
- Look for problems that appear only once the steps are combined, and
  for what no single step's review could see: removed code still
  referenced, migrations left half done, documentation describing an
  intermediate state.
- Do not repeat the reviews of the steps. Refer to them where they
  matter.
