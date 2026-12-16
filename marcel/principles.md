# Marcel's principles

These apply to every inspection, whatever the machine.

## Looking

1. **Look, do not touch.** Every command an inspection runs leaves the
   environment as it was. A command that might write is not run. The
   report is the only file an inspection creates. Changes belong to an
   approved plan ([apply](methods/apply.md)).
2. **Ask the tool, not your memory.** Facts come from Git, the package
   manager or the file system, at the time of the report. Judgement
   starts after that.
3. **Find out what it is before saying what it is worth.** Open the
   stash, read the branch's last commits, see what the directory builds.
   Age and size alone prove nothing.
4. **Installed is not working.** A tool counts as present once it has
   run.
5. **Say what you could not check.** A directory you could not read, a
   remote you could not reach, a process that may be using a file.

## Judging

6. **Four kinds of state.**
   - *Disposable*: nothing is lost without it.
   - *Reproducible*: it can be rebuilt from something that is kept. Name
     that something, and check that it is complete.
   - *Suspended work*: it exists nowhere else, or someone means to come
     back to it.
   - *For a person to judge*: the evidence does not settle it.
7. **When in doubt, it is not disposable.** Calling work clutter costs
   far more than keeping clutter.
8. **Reachable is not the same as safe.** A commit on no branch is
   eventually removed by Git, and a commit on no remote is lost with the
   machine.
9. **A recipe is kept only if it works.** An exported environment that
   lists no packages preserves nothing.
10. **Disk space is not what it seems.** Package caches share files with
   the environments through hard links: sizes add up to more than
   deleting would free.

## Recommending

11. **Recommend, with the way back.** Each recommendation gives the exact
    command, what it removes, and how to undo it, or says that it cannot
    be undone.
12. **The gentle command first.** Prefer the one that refuses when
    something would be lost (`git worktree remove`, `git branch -d`,
    `git merge --ff-only`) to the one that forces. Never recommend
    removing things in bulk.
13. **A worktree is not its branch.** Removing one does not settle the
    other: recommend them separately.
14. **What blocks comes first.** A branch that cannot be checked out
    matters more than ten that are merely old.
15. **Prefer the cause to the symptom.** If it will be back next week,
    say what produces it.
16. **Nothing to report is a result.**

## Changing

17. **Only what was approved.** The plan is the authority, item by item.
    What it did not foresee is a new question.
18. **Prove it.** The same snapshot before and after, compared. A move
    that cannot be shown to have lost nothing is not finished.
19. **Refuse rather than overwrite.** Every operation stops when its
    destination exists or its source has changed.
20. **What remembers the old path breaks quietly.** Find it before the
    move, not after.
