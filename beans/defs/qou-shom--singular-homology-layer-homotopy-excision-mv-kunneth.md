---
# qou-shom
$schema: bean/1.0.0
title: 'Singular homology layer in MathlibExt: homotopy invariance, excision, Mayer–Vietoris, Künneth'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T23:46:34Z
updated_at: 2026-12-22T23:46:34Z
---

Shared Lean core for the two statements that stay cited after qou-e4fb and qou-n0wz closed on their finite models: the multiplicativity of the Euler characteristic for the smooth sphere bundle in `prop:euler-char-stability` (via Mayer–Vietoris over a finite trivialising cover), and the Euler number of the tangent bundle of a smooth closed surface in `lem:unit-tangent-euler-number` (via the Gysin sequence). Route comparison: `/mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/ALLOCATION.md`, section "Route comparison for the triangulation row". Mathlib defines singular homology but proves none of these.

Claimed 2026-12-22T23:46:34Z by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/singular-homotopy-invariance`.

## Steps
- [x] A simplicial homotopy gives a chain homotopy (`MathlibExt/SimplicialHomotopyChain.lean`, May Prop. 5.3).
- [x] Homotopic maps induce chain homotopic singular chain maps and equal maps on singular homology, any coefficients in a preadditive category with coproducts (`MathlibExt/SingularHomotopyInvariance.lean`).
- [ ] Barycentric subdivision and small simplices; excision.
- [ ] Mayer–Vietoris long exact sequence for an open cover by two sets.
- [ ] Künneth over a field (Eilenberg–Zilber).
- [ ] Finite-dimensionality for compact manifolds with a finite good cover; Euler characteristic.

## Done when
All steps are proved in Lean with no sorry and no new axiom, and the two smooth statements above are proved from them.
