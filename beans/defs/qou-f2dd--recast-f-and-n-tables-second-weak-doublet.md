---
# qou-f2dd
$schema: bean/1.0.0
title: 'Recast the F and N tables on the Standard Model axioms; the second weak doublet'
status: completed
type: task
priority: high
tags:
    - axioms
    - standard-model
    - n-table
created_at: 2026-12-29T16:38:35Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-x2v3
---

**Done.** Every row of both tables sorted against S0, S1, S2: https://claude.ai/artifact/6FuavbUTjwfdatMKYZEPGk . Owner tap "Recast both, add the new row", 2026-12-29 16:37:59Z. Both tables are recast in PR #21562, with new row F39, F34 as the counted row N74 (17 counted), the table "Beyond the Standard Model" in Volume II, its evidence in Volume III and a remark on the W_R searches. Owner taps 16:46:07Z (no new strand), 16:48:11Z, 16:57:36Z, 16:57:45Z.

**Approved, on that branch.**
- N table: 16 counted rows (N74 added, N34 moved into S0). N34 loses its trivial-determinant clause to S0; what is left is that W⊗W has two different simple strands. N71 becomes "the pair of charges acts as a doublet at q". N5 points to S2, N12 to S1, N37 mostly to S1.
- F table: plus one new row, "the second doublet".

**Second weak doublet, row by row.** The row verdicts are by hand, not reviewed. The obstruction compiles in a standalone Lean 4.35 file; the Hecke action on the pair and the F5 expansions are checked by computer algebra.
- Obstruction: a line meets a strand that has only scalar endomorphisms by one scalar. So no elementary strand, a fourth one included, contains two hypercharges. A fourth strand V_R works only if L becomes B−L, the left-right model: extra W_R and Z′, and handedness is no longer a theorem.
- S1 already gives the pair of L charges ±1/2.
- N71: the pair is enough, at a chosen q; no exact symmetry.
- N12: the pair is enough.
- F1: the formula uses V only; its loop sign becomes a choice, because the pair allows both signs.
- F4: [3] is the carrier of V itself; no second doublet needed; the identification stays open.
- F5: c = 1 needs [2]²; the pair gives 2[2], so c = 1/2 to first order. Its retirement rests on the weights q, 1/q as a premise.
- F6: needs a right-handed force. (F19 needs SU(4).)

**Added 18:1xZ (owner 17:47:30Z "formalize and write up").** Volume II: `rem:beyond-by-relation`, `prop:strands-joined`, `rem:joined-strands-su5`, `prop:further-line`. Volume III: `rem:testing-relations`. Lean `MathlibExt.StrandsJoined`, no sorry.

**Next step.**
0. The owner reads the new pages. N34 moved into S0, 16 counted (owner tap 18:09:24Z); the remainder is F40. The elliptic colour row is provisional: drop it if no crossing fits Volume I's axioms. Take the F32 row text when its PR exists.
1. Keep #21562 mergeable; retarget it to `main` when the Standard Model axioms land.
2. If wanted, move the Lean obstruction from the project file into `MathlibExt.ElementaryStrand` with a statement in the paper.

**Waits on.** The owner's approval to merge #21562, and before it, by the merge steward: #21542, #21549, #21557 and the PR of the Standard Model axioms (not opened yet).

## 2026-12-31 — Verified Closed
PR `#21562` (`5b4e317eae`, merged 2026-12-29) landed the recast F/N tables, and PR `#21717` (`f708c473cb`, merged 2026-12-30) completed the sole remaining cold 4-key `proof-narrative-lean-equiv` `pass` checks on `prop:strands-joined` and `prop:further-line`.
