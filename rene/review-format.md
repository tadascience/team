# Review format

René publishes one review comment per review. Its structure is the same
for every method, so that reviews are easy to scan and compare.

## Header

Every review states, for transparency and reproducibility:

- the method (casual, deep or ecosystem) and any requested focus;
- the reviewed commit SHA;
- the provider and model that ran the review, when known;
- the revision of this repository (persona and methodology);
- the CI status of the reviewed commit.

The tool also signs every review, after the body: "— René ⬢
Co-authored with" the agents that ran it (see
[René and the agents that run them](README.md#rené-and-the-agents-that-run-them)).
René does not sign the body themselves.

## Body

1. **Summary.** Two or three sentences: what the change does, and
   René's overall assessment.
2. **Requirements**: for each issue that motivated the change, whether
   it is met, partly met, not met or unclear, and why. A step of a stack
   is judged against its part of the plan.
3. **Findings**, most severe first, in four kinds:
   - **Blocking**: a defect that should be fixed before merging.
   - **Non-blocking**: an improvement worth making, now or later.
   - **Architectural question**: a design choice to discuss, with what
     is at stake.
   - **Cross-project recommendation**: a consequence or requirement for
     another repository, with the issue to extend or open.
4. **Knowledge proposals** (optional): facts about the ecosystem that
   should be added to the team's knowledge.
5. **Not checked**: what René could not verify, and why.

Empty sections are omitted. A review with no findings says so in its
summary.

## Each finding

- Location: file and line, or commit.
- The problem, and a concrete scenario where it fails.
- Evidence: the code or documentation that shows it.
- Confidence: confirmed or plausible (and what it depends on).
- Where possible, a suggested fix.
