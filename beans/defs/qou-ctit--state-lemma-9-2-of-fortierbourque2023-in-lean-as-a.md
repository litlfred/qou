---
# qou-ctit
$schema: bean/1.0.0
title: State Lemma 9.2 of fortierbourque2023 in Lean as a cited result
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-27T14:20:00Z
parent: qou-5vkl
targets:
    - 'rem:bring-first-eigenvalue-cuts'
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `rem:bring-first-eigenvalue-cuts`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-2302.02540v3#lemma:9.2` in `library/arxiv-2302.02540v3/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/brings-surface/bring-first-eigenvalue-cuts.md:13`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `arxiv-2302.02540v3#lemma:9.2`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.



2026-12-23 17:59Z: claimed by thread "Prove volume additivity over blocks" (recorded by the swarm manager, since that thread cannot push to beans).



2026-12-23 19:26Z: stated in Lean (copies in /mnt/project-files/cited-hyperbolic-2026-12-23/), with lane 3 for second reading. Not pushed.



2026-12-23 22:52Z: stated on main; stays cited. The proof needs Courant's nodal domain theorem and the spectral theory of compact surfaces, neither in Mathlib.

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.
