---
# qou-53w5
title: State Proposition 1 of gangl2016-weight4 in Lean as a cited result
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T17:46:00Z
parent: qou-5vkl
---

**17 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 1 are in the companion papers.

Blocks that cite it: `conj:gb-depth-period-correspondence`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-1609.05557v1#proposition:1` in `library/arxiv-1609.05557v1/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/mass-archimedean-realisation/gb-depth-period-correspondence.md:49`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `arxiv-1609.05557v1#proposition:1`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:46Z.
