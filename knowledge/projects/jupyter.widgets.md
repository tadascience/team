# jupyter.widgets

Jupyter widgets (the ipywidgets protocol) for R in xeus-r, in three
packages:

- [jupyter.widgets.base](https://github.com/tadascience/jupyter.widgets.base):
  R6 classes `Widget`, `DOMWidget`, `Layout`, `Style`, and display.
- [jupyter.widgets.generate](https://github.com/tadascience/jupyter.widgets.generate):
  generates control classes from the widget model specification.
- [jupyter.widgets.controls](https://github.com/tadascience/jupyter.widgets.controls):
  the generated controls.

Authoritative: each repository's `AGENTS.md`.

## What a reviewer must know

- Built on [hera](hera.md)'s comm and display API, and so affected by
  changes to hera and to [xeus-r](xeus-r.md)'s comms and display.
- Controls are generated: review changes to the generator, not only
  the generated code.
