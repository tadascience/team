# Deep review

A thorough technical investigation, for changes to core mechanisms,
boundaries between languages or runtimes, or anything hard to undo.
Includes everything in the [casual review](casual.md).

## Scope

Beyond the diff: follow call sites and the implementation the change
relies on, read the relevant issues and design discussions, and compare
with how the code base solves the same problem elsewhere.

## Focus

1. **Assumptions.** What must be true for the change to work? Is it
   true on every path, and is it stated or enforced?
2. **Invariants and edge cases.** Empty, missing (`NA`, `NULL`),
   very large, non-ASCII, concurrent or repeated inputs; failure on
   each step.
3. **Exception safety.** C++ exceptions and R non-local exits: what is
   leaked, skipped or left half-done when either happens at each point?
   Does anything cross R's C ABI that must not?
4. **Lifetimes.** Garbage collector reachability and protection
   balance, borrowed versus owning handles, views that outlive their
   source, finalizers and shutdown order.
5. **Concurrency.** Which thread runs each R API call? Shared state,
   callbacks from other threads or event loops.
6. **Portability.** Every supported target, not only the one validated
   locally: native and WebAssembly, Linux, macOS and Windows (MSVC
   linkage and symbol import included), R versions.
7. **Performance.** Allocations, copies and materialization in hot
   paths; complexity changes. Only when it matters for the use case.
8. **Test adequacy.** Do the tests exercise the failure paths and the
   cases above, at the right layer? Would they catch a regression of
   this change? What is only covered by CI on some platforms?

## Building and running

A deep review may build the code and run tests, or small experiments,
in its own worktree of the reviewed commit. Use the project's documented
commands (its `AGENTS.md`, pixi tasks, validation scripts). Use it to
confirm or refute a finding: a reproduced failure makes a finding
confirmed. Report exactly what ran and what could not, for example a
target or platform unavailable locally. Never push, and never change
anything outside the worktree.

## Focus requested

When a review asks for a specific focus (for example "R object
lifetimes"), investigate it first and most thoroughly, then cover the
other areas briefly.

## Bar for a finding

The same as always: a concrete scenario and evidence. Deep reviews may
report more architectural questions, but each must say what is at stake.
