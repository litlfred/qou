---
# qou-fgmt
$schema: bean/1.0.0
title: 'Futer–Guéritaud 2.5 and 1.2 with the metric itself on both sides'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T21:25:00Z
updated_at: 2026-12-26T21:25:00Z
parent: qou-pcit
---

Follow-up to qou-ywrz. Cited: `angled-survey#proposition:2.5`, `angled-survey#theorem:1.2`. Every Lean theorem for them is marked "part". Claimed by "Prove cited information and knot results in Lean".

## Plan
1. Say what it means that a complete hyperbolic metric on the glued simplices without vertices has the angles `p`: a covering by `H3` with isometric deck group, in which each simplex lifts to an ideal tetrahedron with these angles. No placement of the tetrahedra is assumed to match.
2. Theorem 1.2: `p` is a critical point of the volume exactly when there is such a metric. New direction: such a metric gives the completeness equations.
3. Proposition 2.5: the edge equations give a hyperbolic structure on the glued simplices, in which each simplex is its ideal tetrahedron, and it is complete exactly when the completeness equations hold.

## Done when
- [x] The results compile without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statements against the source and signs here.

Issue 20138. Head 5f53549c7d537cbd3d2f37df4135144869b19aa5, bundle `round5/bundles/futer-gueritaud.bundle`. Theorem 1.2 is `isCritical_iff_exists_cover`, Proposition 2.5 is `exists_atlas_complete_iff`. All 1,838 modules that they build on or that use a changed file compile. The first head, ef005eaacc, had three ratchet crossings; 5f53549c7d moves `fix_or_reflect` to `QOU/Core/HermitianFaceFixed.lean` and `exists_lift_of_contractible` to `MathlibExt/LiftContractible.lean`, and drops an unused `open scoped Matrix`. No statement changed.
