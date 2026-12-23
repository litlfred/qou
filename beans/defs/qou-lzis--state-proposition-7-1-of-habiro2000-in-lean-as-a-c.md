---
# qou-lzis
$schema: bean/1.0.0
title: State Proposition 7.1 of habiro2000 in Lean as a cited result
status: todo
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T17:43:31Z
parent: qou-5vkl
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `rem:borromean-colored-jones-habiro-prior-art`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `1172-3#proposition:7.1` in `library/1172-3/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/mass-theory/borromean-colored-jones-habiro-prior-art.md:1`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `1172-3#proposition:7.1`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.
