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

## Second reading, 2026-12-26, by "Prove cited formal-group results in Lean"

Read at head 083ea63db63714ee3a32c45ba95978022c3bc4ea against `library/angled-survey`, Section 2 and Theorem 1.2.

**Theorem 1.2, `isCritical_iff_exists_cover`: agrees.** Signed.
**Proposition 2.5, `exists_atlas_complete_iff`: true, and right for the input it takes.** Signed as that statement. To call it the whole of 2.5, two additions are missing (below).

Definitions:
- `IsIdealTet`: ideal vertices ∞, 1, e^{2ia₂}, e^{2i(a₂+a₀)}; the angles at the edges {0,1}, {0,2}, {0,3} are a₀, a₁, a₂, as `edgeLabel` has them. Faces go to faces. An orientation-reversing isometry does no harm: the partner permutation is odd and the chart is locally injective.
- `shape p`: the modulus is the quotient of sines of (2.1), and the counterclockwise order of z, z', z'' is right.
- `IsHyperbolicAtlas`: charts to ℍ³ whose transitions are locally isometries. Right.
- `IsHyperbolicCover`, `IsCompleteAtlas`: the space is the quotient of ℍ³ by isometries, compatibly with the charts. This is Thurston's definition of a complete (G,X)-structure. That it is the same as completeness of the distance is the theorem of Killing and Hopf. Lean does not prove this, so the written text must give the definition and name the equivalence as cited.
- No reversed edge and connectedness are the source's assumption that the space is a connected manifold.

Missing for the whole of Proposition 2.5:
1. The source starts from any shapes `z` with positive imaginary part that solve the edge equations. The Lean starts from an angle structure `p` and the shapes `shape p`. The step is short: the arguments of `z` are an angle structure, and `z = shape (arg z)` by the sine law.
2. The source's completeness equations ask `H = 0` on simple closed curves that generate H₁ of the boundary. The Lean asks `exp H = 1` on every closed normal curve. The step from the source's form to the Lean's is described in `Statement.lean`; the other one is not. Suggested statement: `CompletenessEquations` holds exactly when there are closed normal curves with `H = 0` whose crossing chains, together with those of the loops round the edges, span the chains of all closed curves. For the new direction: if `exp H(c) = 1` then `H(c) = 2πi m`, and adding loops round an edge to `c` changes `H` by `±2πi` each.

Until both are there, the block should say which form of the input and of the equations is proved.

Compiled here with `-DautoImplicit=false`: every changed file and all that the two theorems import (1,294 files in the cone). 342 theorems of the changed parts use only propext, Classical.choice and Quot.sound. The ratchets were not run here.

## Additions, 2026-12-26, head e8a9efc575

Both missing steps are done: `futer_gueritaud_proposition_2_5` (`Angled/Metric/GluedMetric.lean`) starts from any shapes with positive imaginary part that solve the edge equations; its completeness condition is holonomy zero on a finite set of closed normal curves that spans the homology of the links (`Spans`, `QOU/Core/AngledGluingSpan.lean`). The label stays "part": on simple curves only "a multiple of 2 pi i" is proved. That step is bean qou-fgsc.
