---
# qou-e4fb
$schema: bean/1.0.0
title: 'Formalise in Lean the cited part of prop:euler-char-stability (pivotal trace, Euler characteristic of a fibre bundle)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T16:45:00Z
updated_at: 2026-12-22T16:45:00Z
parent: qou-pcit
---

Cited in `prop:euler-char-stability` (egno2015, hatcher2002). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Item 1 is proved for any additive cyclic trace: `QOU.Torsion.trace_id_tower_of_cyclic`.

## Done when

1. The trace of a pivotal preadditive monoidal category is additive and cyclic in Lean.
2. χ(E) = χ(F)·χ(B) for a fibre bundle of finite CW complexes, or the finite cellular model of it, is in Lean.

No sorry or new axioms, or the owner rules the citation sufficient.

2026-12-22: claimed by thread "Complete the lifting and climax-volume results".

2026-12-22 (thread "Complete the lifting and climax-volume results"): item 1 proved on branch `claude/project-thread-r08moh`: `QOU.LiftingDescent.trace_id_tower_pivotal`. Item 2 proved for the finite cellular model: `MathlibExt.cellEuler_eq_mul`, `cellEuler_sphere_bundle`, file `CellularEulerFibration.lean` in /mnt/project-files/milestone-drain-2026-12-22/round5/R5-F2-followon-lean/. That a bundle of finite CW complexes has such a cell structure stays cited. Both wait for the owner card.

2026-12-22 (thread "Complete the lifting and climax-volume results"): `CellularEulerFibration.lean` is now on branch `claude/project-thread-r08moh`.

2026-12-22 (thread "Complete the lifting and climax-volume results"): merged to main in PR #17497 (merge commit c761bac6b5). Both items of "Done when" are met: the pivotal trace (`trace_id_tower_pivotal`) and the finite cellular model (`cellEuler_eq_mul`, `cellEuler_sphere_bundle`).

- 2026-12-23 (lane 1, thread "Euler characteristic lane"): the cellular-model caveat is replaced in singular homology. Branch `claude/sphere-euler` (606d59f5c1, stacked on `claude/surface-euler-number` → `claude/good-cover-triangulation`): `MathlibExt.SphereEuler.euler_sphere` (χ(Sⁿ) = 1 + (−1)ⁿ, unit sphere of ℝⁿ⁺¹, any field) and `MathlibExt.SphereBundleEuler.euler_sphere_bundle` (χ(E) = (1 + (−1)ⁿ)·χ(B) for an Sⁿ-bundle over a linearly triangulated base; n = 2 is the doubling). Still assumed: the base S_n is triangulated (or has a finite good trivialising cover, `FibreEuler.euler_mul`). Ratchet clean, KG PASS. Waiting on an owner card.
