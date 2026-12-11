# Declaring critical paths

A repository can tell its reviewers, human or AI, which of its paths
need a closer review, and why. It does so in `.github/review.toml`:

```toml
[[critical]]
paths = ["src/xr_safe.hpp", "src/routines.cpp"]
reason = "R execution and exception boundaries"
review = "deep"

[[critical]]
paths = ["hera/"]
reason = "interfaces used by other projects"
review = "ecosystem"
```

- `paths`: a path ending in `/` covers everything under it. Other
  paths are shell patterns, where `*` matches any characters, `/`
  included.
- `reason`: why a change there matters. Reviewers quote it.
- `review`: the method such a change calls for: `casual`, `deep` or
  `ecosystem` ([René's methods](rene/methods/)). Default: `deep`.

The file is read from the pull request's base branch, so that a pull
request cannot lower its own scrutiny. A change to the file itself is
reviewed like any other.

## How René uses it

- `rene queue` orders the open pull requests and shows, for each, the
  method its critical paths and size make likely.
- Before a review, unless a method is requested, René chooses one in a
  short session: what the pull request touches of the declared paths
  weighs most, together with its size and the team's knowledge of which
  projects depend on what.
- The review session reads the declaration and what the pull request
  touches of it.

The declaration is a signal, not a rule: a small change to a critical
path can need a deep review, and a large mechanical change may not.
