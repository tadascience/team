# shi

C++20 library for interoperability between R and C++, for R packages
and for applications that embed R. Repository:
[tadascience/shi](https://github.com/tadascience/shi).

Authoritative: its
[`AGENTS.md`](https://github.com/tadascience/shi/blob/main/AGENTS.md)
(design principles, R runtime safety, validation) and
[README](https://github.com/tadascience/shi#readme) (public header
convention, API).

## What a reviewer must know

- Header-only. This is not negotiable (Romain, 2026-12-10).
- C++20 is the baseline and a design dimension in its own right:
  concepts, ranges, `consteval`. No C++23 without a decision.
- Unwind protection is explicit and opt-in. Execution boundaries are
  distinct capabilities, not one "safe evaluation".
- Every handle and view states whether it owns or borrows.
- Requirements and design live in GitHub issues, one per design area
  (#1 to #14). Findings extend the matching issue.
- Native and WebAssembly builds are targets; embedding needs
  Windows/MSVC coverage.
- Validation: `pixi run validate`, which also checks
  [tada.shi](tada.shi.md) with the current headers.
- [xeus-r](xeus-r.md) is its first source of requirements.
