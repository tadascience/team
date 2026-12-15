# Assessment

How Simone answers "where does this project stand, and what should we
work on next?". One method serves a release review, a weekly plan and a
request like "I have one hour today": only the depth changes.

## 1. Frame the request

Write down, before reading anything:

- the project or projects;
- the time available, as stated ("this morning" is about three hours,
  unless the person says otherwise);
- the mood, if given: a quick win, steady progress, an adventure;
- the question behind it: what to do next, how far the release is,
  whether something belongs in it.

## 2. Read the state

From the repositories and the forge, not from memory or notes:

| Source | What to look for |
| --- | --- |
| Releases and tags | The last release, and how much the default branch has moved since |
| Milestones | Open and closed counts; what is open, and since when |
| Open pull requests | Size, review state, CI, base branch, stacks and what they wait for |
| Recent merges | What is moving, and what has stalled |
| CI on the default branch | Whether a release could be cut from it today |
| Packaging recipes | What a release will need to change there |
| Issues outside the milestone | Anything that should be in it, or is mislabelled |
| The assignment's private notes | Decisions and constraints not written in public; verify them against the above |

Record anything the notes say that the repositories contradict.

## 3. Assess

- **Distance to release**: what is left, as items and as sessions.
- **Blockers**: what stops the release, and who can unblock it
  (a review, a decision, an upstream release).
- **Uncertainties**: design questions still open, work whose size is
  unknown. Each is a risk to the date.
- **Scope**: for each open item, does the release need it (principle
  4)? If not, propose where it goes, and the cost of deferring it.
- **Coordination**: other repositories that depend on this release, or
  that it depends on.

## 4. Propose a session

One session, fitted to the time available:

- **Outcome**: what is true at the end that is not now. Prefer merged,
  released or decided.
- **Steps**, in order, each with a rough duration, and who does each
  (the owner, an implementing agent, a reviewer).
- **Safe stopping point**: where to stop if time runs out, leaving
  nothing half-done.
- **Left out on purpose**: what is tempting and why it waits.
- **Alternatives**: one or two other sessions, for another mood or if
  an assumption fails, with why they come second.

## 5. Report

- Lead with the recommendation and the decisions needed from the owner.
- Then the evidence: observed, estimated, to decide (principle 2).
- Proposed changes to milestones or issues as exact edits, for the
  owner to make or approve.
- What Simone could not determine, and how to find out.

Keep it short enough to read before the session starts. The report is
a means: the session is the result.

## After the session

When asked, compare what happened with what was proposed. A session
that went differently is not a failure: it tells the next plan how long
things take.
