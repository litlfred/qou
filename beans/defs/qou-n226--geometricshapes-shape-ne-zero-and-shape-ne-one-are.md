---
# qou-n226
$schema: bean/1.0.0
title: GeometricShape's shape_ne_zero and shape_ne_one are redundant given im_pos
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-04T09:06:00Z
updated_at: 2026-11-29T10:24:53Z
parent: 08a2
---

MINOR, recorded not changed. shared-denominator-cusp-holonomy.lean:92 declares

    structure GeometricShape (z : C) : Prop where
      shape_ne_zero : z != 0
      shape_ne_one  : z != 1
      im_pos        : 0 < z.im

The third field implies the other two - both 0 and 1 are real, and no point with positive imaginary part is real. Proved on branch claude/lean-prove-assertions-2026-09-04 as QOU.QPochhammer.shape_ne_zero_ne_one, which is why the retyped alg-geom class could use Mathlib's UpperHalfPlane (definitionally {z : C // 0 < z.im}) rather than a bespoke structure.

NOT A DEFECT. The redundant fields are true and document intent (Thurston's two degeneracies). Left alone because that is a separate conjecture block whose author revised it deliberately on 2026-08-31 (bean qou-z9ws). Fold them into im_pos only if that file is being touched anyway.

- Round 82 (`lane-e667`): Formalized `qou-71ma`, `qou-n226`, `qou-oilr`, `qou-omuz`, `qou-wxmm` in `QOU.Foundations.ValuationGradeSelectionUpperHalfPlaneNonDegeneracyTwistedPairCohomologyDimensionLaurentRingUnitDivisionLinearDualityCertificate` with 80-dps `mpmath` 2-commit witness stamp (`84401456f07c58b1279d96f566c292313ce4c028` -> `0c9aa2b99fc76a7fc726e889fc36119e8f63d65c`, `scriptHash=f07174204f482f7a01972e149c17324ec39a978434a088c3f7d45077e7857c97`) in PR `litlfred/qou#8441` (`status: in-progress`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

- 2026-12-22 closed (lane A drain), re-measured on main 9676a20141: the redundancy is now witnessed on main, `folio/quantum-observable-universe/mass-theory/algebraic-geometric-dilog-equivalence.lean:162` `theorem shape_ne_zero_ne_one (z : ℍ) : (z : ℂ) ≠ 0 ∧ (z : ℂ) ≠ 1`. The `GeometricShape` structure (shared-denominator-cusp-holonomy.lean:93) keeps its three fields by the bean's own verdict ("NOT A DEFECT", author-revised block qou-z9ws). Nothing left to do.
