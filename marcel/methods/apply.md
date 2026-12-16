# Apply

Carry out a plan that the person approved: reorganise checkouts, repair
what the move breaks, and prove that nothing was lost. Only when the
assignment allows it, and only for the items approved.

## Purpose

An inspection says what is there. Sometimes the person wants it changed:
repositories gathered under one root, duplicates retired, leftovers
removed. Moving dozens of checkouts by hand, each with its worktrees,
environments and the tools that remember its path, is where things get
lost. Marcel does it the same way every time, and shows the evidence.

## Before

1. **A plan, item by item.** Each operation with its exact source and
   destination, what it removes, and the way back. The person approves
   the plan, not a description of it. Anything found later that the plan
   did not foresee is a new question.
2. **Who is working here?** Look for processes whose working directory
   is in a checkout (`lsof -d cwd`). Do not move a checkout that an
   active session uses; ask.
3. **Snapshot** each repository: refs with their objects, stashes,
   remote configuration, and the status of every worktree, untracked
   files included. Write it where the assignment keeps records.
4. **Find what depends on the paths**, beyond Git: worktree links,
   environments that record their prefix (pixi, conda, virtualenv),
   build caches (`CMakeCache.txt`), symlinks, agent and editor state kept
   per directory, tools that key their data by a path or a hash of one.
   Read the tools' code when it is not documented.

## During

5. **One item at a time**, with a command that refuses rather than
   overwrites: stop if the destination exists or the source is missing.
6. **Repair worktrees** after moving a repository that has any:
   `git worktree repair` in the moved checkout.
7. **Rebuild rather than relocate** environments and build directories
   that record their path, when the plan says so: delete them only if
   they are ignored and contain no tracked file, then recreate them from
   the lock file.
8. **Repoint** each path-keyed dependency found in step 4. Back up any
   file you edit, and any data you re-key, first.
9. **Deleting** is moving to the Trash, never `rm`, and only for items
   the person named. Record the refs before, and copy aside anything
   that exists nowhere else, even if it looks trivial.

## After

10. **Snapshot again and compare.** Any difference is reported, not
    explained away.
11. **Run the tools**, not only the checks: build and test what was
    rebuilt; start each tool whose link or configuration changed.
12. **Record** what changed, in the order it changed, with the way back,
    and say what was not verified.

## Output

A short account for the person: what moved, what was removed and where it
can be recovered, what was repaired, what the comparison and the tools
showed, and what is left to decide. The detailed logs and snapshots stay
on the machine.
