# xeus-r

Jupyter kernel for R, built on [xeus](https://github.com/jupyter-xeus/xeus).
Repository: [jupyter-xeus/xeus-r](https://github.com/jupyter-xeus/xeus-r),
under Project Jupyter governance.

Authoritative: the repository's
[`AGENTS.md`](https://github.com/jupyter-xeus/xeus-r/blob/main/AGENTS.md)
(build, validation, R runtime safety, protocol requirements).

## What a reviewer must know

- Two targets: native kernels (xeus-zmq) and WebAssembly kernels
  (xeus-lite, Emscripten). Changes preserve both unless scoped
  otherwise. WebAssembly steps the R REPL a line at a time.
- C++17 with cpp11 today. It will eventually move from cpp11 to
  [shi](shi.md) (Romain, 2026-12-11). R execution and exception
  boundaries live in `src/xr_safe.hpp`.
- Validation is `dev/validate.sh` (native and WebAssembly); it builds
  and installs the kernel before testing. Reports must state what ran.
- The kernel's R code is moving out of the `hera/` directory, and hera
  becomes a separate extension package
  ([#314](https://github.com/jupyter-xeus/xeus-r/issues/314)).
- Changes to comms, display or the kernel API can affect
  [jupyter.widgets](jupyter.widgets.md) and
  [jupyter.htmlwidgets](jupyter.htmlwidgets.md), through hera.
- Its R interoperability patterns are design inputs for
  [shi](shi.md) ([ecosystem](../ecosystem.md)).
