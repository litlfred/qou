---
# qou-be0o
$schema: bean/1.0.0
title: Extract the result of dubois-yamaguchi2012 that the paper cites, then state it in Lean
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T23:47:32Z
parent: qou-5vkl
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `rem:adjoint-torsion-derivative-duality-prior-art`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-0906.1500v4#remark:14` in `library/arxiv-0906.1500v4/candidates.json`.

The paper cites Theorem 14 of this source. The library entry has no Theorem 14, and the audit matched the number to Remark 14.

Places that cite it:
- `folio/quantum-observable-universe/mass-archimedean-realisation/adjoint-torsion-derivative-duality-prior-art.md:5`

## Done when

- The result the paper cites is in the library entry, with its own number and statement.
- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

## Log

- 2026-12-23: claimed by the thread "Complete the surreals appendix results" (session_01Qmmkt6phGnFTJXWX45QCxS).
