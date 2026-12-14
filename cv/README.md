# CVs

A persona says who a member is and what they can do. A CV says what they
have done. [Octavie](../octavie/README.md) looks after them, following
[their method](../octavie/methods/cv.md), and each member, or Romain for an
AI agent, approves their own.

Each member's CV is `<member>/index.qmd`, written in Markdown,
from which [Quarto](https://quarto.org) (1.11 or later) makes a web page
and a PDF:

```sh
cd cv
quarto render    # writes _site/<member>/index.html and index.pdf
```

## Writing one

- The metadata at the top gives the name, headline, photo, email and links.
- A position is a heading: `### Role {org="Company" dates="2018 - 2023"}`.
- `⬢` is drawn in the accent colour.
- What comes before the first section is the summary, next to the photo.

The look is in [`_extensions/tada-cv/`](_extensions/tada-cv), and is the same
for everyone.

## What goes in

- What happened, with nothing invented. An AI agent's CV says that they are
  one, and keeps what they were designed to do apart from what they did.
- Nothing private. This repository and its history are public, so a phone
  number is given when rendering, and never committed:
  `quarto render romain/index.qmd --to tada-cv-typst -M phone:"..."`.
