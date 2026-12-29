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
updated_at: 2026-12-29T16:44:06Z
parent: qou-x2v3
---

**Done.** Every row of both tables sorted against S0, S1, S2: https://claude.ai/artifact/6FuavbUTjwfdatMKYZEPGk . Owner tap "Recast both, add the new row", 2026-12-29 16:37:59Z. Both tables are recast on branch `claude/recast-fn-tables-2026-12-29` (2c4c9726), with new row F39; no PR yet, the owner reads the pages first.

**Approved, on that branch.**
- N table: stays at 16 counted rows (count of #21549). N34 loses its trivial-determinant clause to S0; what is left is that W⊗W has two different simple strands. N71 becomes "the pair of charges acts as a doublet at q". N5 points to S2, N12 to S1, N37 mostly to S1.
- F table: 30 active and 7 retired rows, plus one new row, "the second doublet".

**Second weak doublet, row by row.** The row verdicts are by hand, not reviewed. The obstruction compiles in a standalone Lean 4.35 file; the Hecke action on the pair and the F5 expansions are checked by computer algebra.
- Obstruction: a line meets a strand that has only scalar endomorphisms by one scalar. So no elementary strand, a fourth one included, contains two hypercharges. A fourth strand V_R works only if L becomes B−L, the left-right model: extra W_R and Z′, and handedness is no longer a theorem.
- S1 already gives the pair of L charges ±1/2.
- N71: the pair is enough, at a chosen q; no exact symmetry.
- N12: the pair is enough.
- F1: the formula uses V only; its loop sign becomes a choice, because the pair allows both signs.
- F4: [3] is the carrier of V itself; no second doublet needed; the identification stays open.
- F5: c = 1 needs [2]²; the pair gives 2[2], so c = 1/2 to first order. Its retirement rests on the weights q, 1/q as a premise.
- F6: needs a right-handed force. (F19 needs SU(4).)

**Next step.**
1. When the owner says yes to the PR: base it on `claude/standard-model-axioms-2026-12-29`, add the row in `docs/coordination/owner-rulings.md`, regenerate the `.jsonld`, run the paper preflight.
2. Owner card on a fourth strand is open. Recommended: no new strand.
3. If wanted, move the Lean obstruction from the project file into `MathlibExt.ElementaryStrand` with a statement in the paper.

**Waits on.** The owner's two answers. Then, for the merge, by the merge steward: #21542, #21549, #21557, and the PR of the Standard Model axioms (not opened yet).
