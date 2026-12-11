# tada.shi

The R package distributing [shi](shi.md)'s headers to R packages via
`LinkingTo`. Repository:
[tadascience/tada.shi](https://github.com/tadascience/tada.shi).

Authoritative: its
[`CONTRIBUTING.md`](https://github.com/tadascience/tada.shi/blob/main/CONTRIBUTING.md).

## What a reviewer must know

- Headers are synced from a recorded shi commit. Never edit
  `inst/include/` here; CI fails a pull request whose headers differ.
- Same public include paths as the standalone library.
- Integration tests build downstream packages with C++20 and run with
  `NOT_CRAN=true`; the CRAN smoke test needs no compiler.
- Generated binding files are committed; tests do not run the
  generator.
