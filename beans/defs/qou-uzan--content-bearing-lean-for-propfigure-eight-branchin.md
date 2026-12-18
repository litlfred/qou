---
# qou-uzan
$schema: bean/1.0.0
title: 'Content-bearing Lean for prop:figure-eight-branching-rule'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:50Z
updated_at: 2026-12-15T15:00:00Z
parent: qou-uisz
---

The lean.ref of prop:figure-eight-branching-rule was dropped because figure_eight_branching_rule is a reflexive X = X (and skewSYTCount is opaque := 0). Restate in figure-eight-branching-rule.lean: chi(4_1, lambda) defined via a seminormal representation equals (f3 + f111 - f21) - f21 h^2, with skewSYTCount defined (e.g. via Mathlib SYT), proved or sorry + -- Ref: [hoefsmit1974]; then restore the lean.ref. Also the file's axiom figure_eight_b_zero_iff_row_or_col_axiom should become a theorem once skewSYTCount is defined.

From the narrative-proof owner-items pass, 2026-11-29.

## Drain note 2026-12-15

Grouped on theme card B (Lean de-vacuification and gaps) for the owner. (thread "Draw the nine paper figures".)

## Re-check 2026-12-15

Re-checked 2026-12-15 and handed to the Lean foundations work, rank 1 of 6 (owner card "Re-check, hand to Lean foundations"). Status and next step: /mnt/project-files/milestone-drain-2026-12-15/batch-figures-followup/lean-gaps-handoff.md.

## 2026-12-15: stage 1, PR litlfred/qou#14791 (issue #14790)
Proved in HeckeTemperleyLieb/Fig8SeminormalTrace.lean, ring-first (q and 1 - q^4 units): tr rho_mu((s1 s2^-1)^2) = |R| + |C| + |X|(-1 + 2h^2 + h^4), with R, C, X the tableau classes fixed by the cells of 1, 2, 3. Owner card: "Yes, over a field for now". Matrix-admit card pending.
Stage 2, next: show |R|, |C|, |X| equal SkewSYT.skewSYTCount on the list-Partition side and discharge hbranch. This needs a bridge between YoungDiagram SYT branching (SYTBranchingBijection eraseMax/insertMax) and the Partition corner recursion. No such bridge exists in the corpus yet.

## 2026-12-15 stage 2 done
PR #14826 (head 031ff14972, on top of #14791/#14807): Fig8ClassCount proves the class counts equal SkewSYT.skewSYTCount; figure_eight_branching_rule_seminormal states the figure-eight branching rule with no hbranch (field, q ≠ 0, q⁴ ≠ 1). Independent review: no FAILs. Waiting on owner cards: merge #14826; repoint block lean.ref.

2026-12-15: PR #14826 merged; block cites figure_eight_branching_rule_seminormal.
