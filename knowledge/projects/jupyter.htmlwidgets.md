# jupyter.htmlwidgets

htmlwidgets in Jupyter through xeus-r, in two repositories released
separately:

- [r-jupyter/jupyter.htmlwidgets](https://github.com/r-jupyter/jupyter.htmlwidgets):
  the R package, which also serves widget dependencies over HTTP.
  Authoritative: its
  [`AGENTS.md`](https://github.com/r-jupyter/jupyter.htmlwidgets/blob/main/AGENTS.md).
- [r-jupyter/jupyterlab-r-htmlwidget](https://github.com/r-jupyter/jupyterlab-r-htmlwidget):
  the JupyterLab extension. Authoritative: its
  [`AGENTS.md`](https://github.com/r-jupyter/jupyterlab-r-htmlwidget/blob/main/AGENTS.md).

## What a reviewer must know

- The two speak a versioned comm protocol, the contract between their
  releases:
  [`PROTOCOL.md`](https://github.com/r-jupyter/jupyterlab-r-htmlwidget/blob/main/PROTOCOL.md).
  A change on one side must keep to it, or add a version.
- The R side displays widgets over a comm, through [hera](hera.md),
  and so is affected by changes to hera and to [xeus-r](xeus-r.md)'s
  comms and display.
