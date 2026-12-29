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
updated_at: 2026-12-29T20:20:00Z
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

**State 2026-12-29 20:20Z. Stopped; the owner hands over to another agent** (20:18:48Z "agent taking over. stand down."). PR #21562 is a draft on `main`, mergeable, head 46d8d44b7. `main` with the Standard Model axioms is merged in, 12 rows are counted, F32 is a sum over orderings (#21573), `mathlibContrib` is pinned to c4620056a4. S0 says that the crossings of V and W have two eigenvalues, so "not elliptic" is a consequence; the elliptic colour row stays.
- Passed: named-choices ratchet, references.bib, graph check (one small merge before this head).
- Not run on this head: paper preflight, strangler ratchet, Lean build with the new pin.

**Next step.**
1. Add the six row splits the owner approved. Apply commit cdb09a3cec (branch `claude/named-choices-splits-2026-12-29`) to #21562 at head 46d8d44b7. The steps are in the project memory note `n26-n12-force-strands-dec29`.
2. Run the three checks above. Keep the committed indices: `gen-volume-indices.ts` without the mathlib4 fork drops 187 Lean links.
3. An independent check of `prop:strands-joined` and `prop:further-line` against `MathlibExt.StrandsJoined`; so far only the author's.
4. The owner reads the pages.

**Waits on.** The owner's approval to merge #21562. The PRs before it are in `main`.
