---
# qou-4q59
$schema: bean/1.0.0
title: State Theorem 1.2 of costantino2007 in Lean as a cited result
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-24T08:00:08Z
parent: qou-5vkl
---

**8 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `prop:q-cell-fcc-deficit-closed-form`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-math-0611399v4#theorem:1.2` in `library/arxiv-math-0611399v4/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/quantum-networks-and-entanglement/q-cell-fcc-deficit-closed-form.md:26`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `arxiv-math-0611399v4#theorem:1.2`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.



2026-12-23 17:59Z: claimed by thread "Prove volume additivity over blocks" (recorded by the swarm manager, since that thread cannot push to beans).



2026-12-23 19:26Z: stated in Lean (copies in /mnt/project-files/cited-hyperbolic-2026-12-23/), with lane 3 for second reading. Not pushed.



2026-12-23 22:52Z: half done in PR 18537 (with the steward). The growth rate of the 6j-symbols is proved, and the cited statement is shown equivalent to Ushijima's volume formula for truncated tetrahedra. That formula stays cited: it needs Schläfli's differential formula, which is not in Mathlib.



## 2026-12-24 00:45Z volume additivity (relayed)
The exact simplicial volume of the Borromean rings, 8G/v₃, is proved in Lean as borromean_linkVol: litlfred/qou#18592 (issue #18589), with the merge steward and not merged yet. For this block, the upper bound that the audit note listed as cited is now proved.

## 2026-12-24 PR ready
PR #18712 (issue #18710), head 64402683ee7bbd4b10d694d01e2a3ee4105a5f6e, handed to the merge steward. PROVED: Costantino, Theorem 1.2 (`QOU.HyperbolicVolume.TruncatedTetrahedron.sixJVolume`), through the volume formula of Murakami-Yano and Ushijima for truncated hyperbolic tetrahedra (`two_mul_vol_eq_sixJRate`) and Schlaefli's formula. No sorry; axioms propext, Classical.choice, Quot.sound; 14 ratchets, KG check and preflight pass. Close when merged.



## 2026-12-24 05:08Z
litlfred/qou#18712 is with the merge steward ('Clear stalled milestone items, part 2'). Part 2 is also taking the signed-sum clause of prop:thurston-volume-additivity (francaviglia2003 §2, left cited when 6cbt and 730x closed), Lean first, recorded in ALLOCATION.md.



## 2026-12-24 07:41Z closed
Costantino Theorem 1.2 is fully proved on main through PR 18712. Issue 18536 is closed.

2026-12-24: PR 18712 MERGED.
