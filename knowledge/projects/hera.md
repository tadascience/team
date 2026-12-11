# hera

R package for extending xeus-r: rich representations, display data,
comms, cell options. Repository:
[tadascience/hera](https://github.com/tadascience/hera).

Authoritative: its [README](https://github.com/tadascience/hera#readme).

## What a reviewer must know

- Extension-facing, CRAN-able: loading it has no side effects, and its
  functions degrade gracefully outside a kernel, so packages can depend
  on it.
- It calls the kernel through a versioned kernel API and is released
  independently of xeus-r. Its README holds the compatibility table.
- It moved out of xeus-r
  ([jupyter-xeus/xeus-r#314](https://github.com/jupyter-xeus/xeus-r/issues/314)).
- Its display and comm API is used by [jupyter.widgets](jupyter.widgets.md)
  and [jupyter.htmlwidgets](jupyter.htmlwidgets.md). Any change to it,
  or to its behaviour, must be checked against their uses.
