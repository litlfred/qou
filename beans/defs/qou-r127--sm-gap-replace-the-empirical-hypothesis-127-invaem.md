---
# qou-r127
$schema: bean/1.0.0
title: 'SM gap: replace the empirical hypothesis 127 < invAEM in sm_orderedRing_rg_threshold_obstructions'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:37Z
updated_at: 2026-12-13T15:26:41Z
parent: qou-4iop
---

## Gap
The lemma carries 127 < 1/alpha_EM as a hypothesis, a bound taken from the measured value, inside a proof statement.

## Lean class / file
lemma sm_orderedRing_rg_threshold_obstructions (StandardModel/)

## What would discharge it
Replace it with a structural hypothesis or derive the bound; keep the measured comparison out of the proof. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14065 audit, item 4. Epic qou-4iop, milestone qou-htfv.


2026-12-13: re-id'd from qou-ar4v, which collided with an existing bean (W1 route 3). The old qou-ar4v is restored to todo.


2026-12-13: parametric replacements written and verified (lean -DautoImplicit=false exit 0, axioms propext/Classical.choice/Quot.sound): rg_unification_invA3_gt_of_window, rg_weinberg_sinSq_gt_of_window, sm_orderedRing_rg_threshold_obstructions_derived. Derived thresholds: alpha_EM^-1 > 2834000/23862 (alpha_s<1/13) and >= 10900/108 (sin^2 > 33/100, 0<t<1). Patch parked at /mnt/project-files/sm-closure/qou-r127-parametric-rg-bounds.patch pending owner card (add-alongside vs rewrite-in-place incl. two Sweedler theorems vs leave).


2026-12-13: owner chose option B (card 12:43Z). Done on PR 14076 commit 0278c67625 (issue 14110): four theorems rewritten to derived thresholds (incl. gqw_minimal_sm_desert_undershoot), two parametric theorems added; lean exit 0 strict flags; standard axioms. Open until merged.


2026-12-13: PR 14076 merged 15:26Z.
