---
# qou-q0qn
$schema: bean/1.0.0
title: State Theorem 9.0.6 of taylor-woodward2005 in Lean as a cited result
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T22:20:00Z
parent: qou-5vkl
---

**8 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `prop:q-cell-fcc-deficit-closed-form`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-math-0305113v3#theorem:9.0.6` in `library/arxiv-math-0305113v3/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/quantum-networks-and-entanglement/q-cell-fcc-deficit-closed-form.md:26`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `arxiv-math-0305113v3#theorem:9.0.6`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

2026-12-23T22:20Z, claimed by "Prove cited information and knot results in Lean" (lane R5-N7). Order: check the seven formulas of the theorem numerically, write the statement, second reader, then the proof from the three-term recurrence of the 6j symbols (MathlibExt/QuantumSixJ/RacahRecurrence.lean).
