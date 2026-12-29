---
# qou-f2dd
title: 'Recast the F and N tables on the Standard Model axioms; the second weak doublet'
status: in-progress
type: task
priority: high
tags:
    - axioms
    - standard-model
    - n-table
created_at: 2026-12-29T16:38:35Z
updated_at: 2026-12-29T16:38:35Z
parent: qou-x2v3
---

**Done.** Every row of both tables sorted against S0, S1, S2: https://claude.ai/artifact/6FuavbUTjwfdatMKYZEPGk . Owner tap "Recast both, add the new row", 2026-12-29 16:37:59Z. Nothing in the paper is edited yet.

**Approved, to do.**
- N table: stays at 16 counted rows (count of #21549). N34 loses its trivial-determinant clause to S0; what is left is that W⊗W has two different simple strands. N71 becomes "the pair of charges acts as a doublet at q". N5 points to S2, N12 to S1, N37 mostly to S1.
- F table: 30 active and 7 retired rows, plus one new row, "the second doublet".

**Second weak doublet, row by row.** By hand; no Lean compiled, not reviewed.
- Obstruction: a line meets a strand that has only scalar endomorphisms by one scalar. So no elementary strand, a fourth one included, contains two hypercharges. A fourth strand V_R works only if L becomes B−L, the left-right model: extra W_R and Z′, and handedness is no longer a theorem.
- S1 already gives the pair of L charges ±1/2.
- N71: the pair is enough, at a chosen q; no exact symmetry.
- N12: the pair is enough.
- F1: the formula uses V only; its loop sign becomes a choice, because the pair allows both signs.
- F4: [3] is the carrier of V itself; no second doublet needed; the identification stays open.
- F5: c = 1 needs [2]²; the pair gives 2[2], so c = 1/2 to first order. Its retirement rests on the weights q, 1/q as a premise.
- F6: needs a right-handed force. (F19 needs SU(4).)

**Next step.**
1. Branch from `claude/standard-model-axioms-2026-12-29`, take the N count of #21549, edit both tables, add the new F row. The new row states a premise; no axiom and no strand is added.
2. Compile the Lean draft of the obstruction (`one_charge`, `no_two_charges`; project file `second-doublet-2026-12-29/SecondDoublet.lean`).
3. Check by a second route that a line has dimension d with d² = 1, and the Hecke action on the pair; look up current W_R mass limits.
4. Put the fourth-strand question to the owner. Recommended: no new strand.

**Waits on.** Merge, by the merge steward: #21542, then #21549, and #21557, then the PR of the Standard Model axioms (not opened yet). The edits themselves wait on nothing.
