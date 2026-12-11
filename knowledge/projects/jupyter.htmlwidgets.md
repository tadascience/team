# jupyter.htmlwidgets

htmlwidgets in Jupyter through xeus-r. Repository:
[tadascience/xeus-r-htmlwidget](https://github.com/tadascience/xeus-r-htmlwidget).

Authoritative: its
[`AGENTS.md`](https://github.com/tadascience/xeus-r-htmlwidget/blob/main/AGENTS.md).

## What a reviewer must know

- Two parts in one repository: a JupyterLab extension
  (`xeus_r_htmlwidget`, TypeScript and Python packaging) and the R
  package `jupyter.htmlwidgets` in `r/`, which also provides HTTP
  support.
- The R side displays widgets over a comm, through [hera](hera.md),
  and so is affected by changes to hera and to [xeus-r](xeus-r.md)'s
  comms and display.
