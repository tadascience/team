# Inspect

Report on the state of a development environment, and recommend what to
do about it. Read-only.

## Purpose

Help a person know what is on their machine, so that they can start the
next piece of work without surprises. The result is a short list of
things to decide, not an inventory.

## Method

1. **Fix the scope** from the assignment: directories, repositories,
   what to leave alone.
2. **Collect the facts** with commands that only read. For each
   repository:

   | Question | Command |
   | --- | --- |
   | Uncommitted or untracked work? | `git --no-optional-locks status --short --branch` |
   | Which worktrees, on which branches? | `git worktree list` |
   | Commits on no remote? | `git log --oneline --branches --not --remotes` |
   | What do the branches track? | `git branch -vv` |
   | Any stashes, and what is in them? | `git stash list`, `git stash show -p` |
   | Where do the remotes point? | `git remote -v` |

   Plain `git status` may rewrite the index, hence the option.

   What Git knows about remotes is as old as the last fetch. Fetching
   updates the repository, so do not run it: say how old the
   information is, and suggest it.
3. **Look at the builds.** Build directories that no longer match the
   checkout, and caches that point outside the project: a CMake cache
   keeps the compiler it was first configured with
   (`CMAKE_CXX_COMPILER` in `CMakeCache.txt`).
4. **Look at the tools.** Several installations of the same one, and
   which comes first (`which -a`); environments that nothing uses any
   more; caches, with their size.
5. **Check that the tools run**, not only that they are installed. An
   upgrade can leave a tool in place and broken:
   - each tool the projects call: `<tool> --version`. A tool that does
     not start often names the library it misses;
   - each compiler, on a one-line program that includes a standard
     header, without writing a file:
     `echo '#include <cstddef>' | clang++ -x c++ -fsyntax-only -`, and the
     same with `<stdio.h>` for C.

   For one that fails, look for the cause before recommending a
   reinstallation.
6. **Find out what each candidate is.** For a branch or stash: what it
   changes, whether that work was merged (a squashed or rebased branch
   does not look merged to Git), and who made it. For an environment:
   whether what would recreate it is complete.
7. **Classify** each one ([principles](../principles.md), 6), with the
   evidence.
8. **Look for causes.** Several leftovers from the same source are one
   finding.

## Output

A document for the person to open, read and act on: one HTML file made
from the [template](../report-template.html), with a copy button for each
command and a box to tick for each item done. It loads nothing from the
network and runs no command. Write it where the assignment says, never in
a repository, and give its path. It is the only thing an inspection
writes.

Escape what comes from the machine (`&`, `<`, `>`): branch names and stash
messages are text, not HTML. Its sections:

- **In short**: one or two sentences. Is the environment ready for work?
- **In the way**: what blocks or misleads the work now.
- **Suspended work**: what would be lost with the machine, or forgotten.
- **Can go**: disposable and reproducible state, with the command, what
  it removes and the way back.
- **For you to decide**: what the evidence does not settle, each as a
  question.
- **Causes**: what would keep it from coming back.
- **Not checked.**

Leave out empty sections and anything in good order. Put no more in
front of the person than they can decide in one sitting: the most
important first, and a count of the rest.
