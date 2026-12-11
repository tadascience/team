# The ecosystem

tada.science's projects form two groups that meet in xeus-r: Jupyter
tooling for R, and R/C++ interoperability.

```
            xeus (C++ kernel framework, Project Jupyter)
              │
            xeus-r (Jupyter kernel for R; C++17, cpp11)
              │  kernel API             ┊ requirements
            hera (R extension API)      ┊
              │  display, comms         ▼
   ┌──────────┴───────────┐           shi (C++20 header-only library)
jupyter.widgets    jupyter.htmlwidgets    │  same headers
(base, controls,   (JupyterLab extension  tada.shi (R package)
 generate)          + R package)
```

## Projects

| Project | Repository | Page |
| --- | --- | --- |
| xeus-r | [jupyter-xeus/xeus-r](https://github.com/jupyter-xeus/xeus-r) | [xeus-r](projects/xeus-r.md) |
| hera | [tadascience/hera](https://github.com/tadascience/hera) | [hera](projects/hera.md) |
| shi | [tadascience/shi](https://github.com/tadascience/shi) | [shi](projects/shi.md) |
| tada.shi | [tadascience/tada.shi](https://github.com/tadascience/tada.shi) | [tada.shi](projects/tada.shi.md) |
| jupyter.widgets | [base](https://github.com/tadascience/jupyter.widgets.base), [controls](https://github.com/tadascience/jupyter.widgets.controls), [generate](https://github.com/tadascience/jupyter.widgets.generate) | [jupyter.widgets](projects/jupyter.widgets.md) |
| jupyter.htmlwidgets | [tadascience/xeus-r-htmlwidget](https://github.com/tadascience/xeus-r-htmlwidget) | [jupyter.htmlwidgets](projects/jupyter.htmlwidgets.md) |
| xeus | [jupyter-xeus/xeus](https://github.com/jupyter-xeus/xeus) | upstream, see xeus-r |

## Relationships

- **xeus-r → hera.** hera is becoming an extension-facing R package,
  separate from the kernel's own R code, and released independently
  ([jupyter-xeus/xeus-r#314](https://github.com/jupyter-xeus/xeus-r/issues/314)).
  hera calls the kernel through a versioned kernel API. Changes to that
  API must be checked against hera's compatibility table.
- **hera → widgets.** jupyter.widgets and jupyter.htmlwidgets use hera's
  display and comm API (`display_data()`, `register_comm_target()`,
  `new_comm()`, `CommManager`, `mime_bundle()`). A change to that API is
  a change for them.
- **xeus-r → widgets.** The widget packages also depend on the kernel
  itself, through hera: how comms are opened, routed and closed, how
  display data and updates reach the front end, and what the kernel
  API offers. A change to xeus-r's comm, display or kernel API
  behaviour can break them even when hera's R API is unchanged
  (Romain, 2026-12-11).
- **xeus-r ⇢ shi.** xeus-r and shi are developed in parallel. xeus-r's
  practical needs inform shi's design: each R interoperability pattern
  in xeus-r is a design input for a C++20 API in shi, recorded in the
  matching shi issue. xeus-r does not depend on shi yet: it uses cpp11
  and C++17 (Romain, 2026-12-11).
- **shi → tada.shi.** tada.shi distributes shi's headers to R packages,
  synced from a recorded shi commit, with the same include paths.
  Header changes are made in shi.

### shi issues and the xeus-r areas they relate to

| shi issue | xeus-r area |
| --- | --- |
| #1 execution boundaries and unwind protection | `src/xr_safe.hpp`, the main loop |
| #2, #9, #12 ownership, external pointers, diagnostics | sessions, comms, native routines |
| #4 expressions and calls | native evaluation |
| #5 UTF-8 | parsing, display |
| #6, #7, #8 routine registration, lists, named arguments | `src/routines.cpp` |
| #10 embedding R | `main.cpp`, the main loop |
| #11 parsing and source references | native REPL parsing |
| #13 graphics devices | graphics capture |
| #14 condition observation | condition handling |

## Architectural decisions

| Decision | Source |
| --- | --- |
| shi is a header-only C++ library. This is not negotiable. | Romain, 2026-12-10; shi README (CMake interface target) |
| C++20 capabilities are a primary design dimension of shi. | shi `AGENTS.md`, issues |
| Unwind protection in shi is opt-in, never an implicit cost. | shi README and `AGENTS.md` |
| tada.shi is a separate R package distributing shi's headers. | tada.shi README and `CONTRIBUTING.md` |
| shi requirements live in shi's issues, one per design area. | shi `AGENTS.md` |
| xeus-r supports native and WebAssembly kernels; changes preserve both. | xeus-r `AGENTS.md` |
| hera is an extension-facing package: no side effects on load, graceful outside a kernel. | hera README, xeus-r#314 |

## What a cross-project review looks for

- A change to xeus-r's R interoperability: is there a shi requirement
  in it? Which issue?
- A change to hera, or to xeus-r's comms, display or kernel API: how
  does it affect jupyter.widgets and jupyter.htmlwidgets, and is hera's
  compatibility table still right? Say so even in a casual review.
- A change to shi's public headers: does tada.shi need a sync, and do
  both distributions keep identical include paths?
- Tooling: the projects converge on pixi environments from conda-forge.
  Divergent build or CI setups are worth noting.
