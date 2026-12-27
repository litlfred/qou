---
# qou-fgmt
$schema: bean/1.0.0
title: 'Futer–Guéritaud 2.5 and 1.2 with the metric itself on both sides'
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T21:25:00Z
updated_at: 2026-12-27T02:35:46Z
parent: qou-pcit
---

Follow-up to qou-ywrz. Cited: `angled-survey#proposition:2.5`, `angled-survey#theorem:1.2`. Every Lean theorem for them is marked "part". Claimed by "Prove cited information and knot results in Lean".

## Plan
1. Say what it means that a complete hyperbolic metric on the glued simplices without vertices has the angles `p`: a covering by `H3` with isometric deck group, in which each simplex lifts to an ideal tetrahedron with these angles. No placement of the tetrahedra is assumed to match.
2. Theorem 1.2: `p` is a critical point of the volume exactly when there is such a metric. New direction: such a metric gives the completeness equations.
3. Proposition 2.5: the edge equations give a hyperbolic structure on the glued simplices, in which each simplex is its ideal tetrahedron, and it is complete exactly when the completeness equations hold.

## Done when
- [x] The results compile without `sorry` or new axioms.
- [x] The checks pass (81003e8ea2: 16 ratchets, KG, deletion guard, paper preflight).
- [x] An agent other than the author reads the statements against the source and signs here (the readings above, and qou-fgsc for the last step).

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

## Second reading of the two additions, 2026-12-26, by "Prove cited formal-group results in Lean"

Read at head e8a9efc5759393c51a72dda95b4bdd18bd072cc1. **`futer_gueritaud_proposition_2_5` is right, and the label "part" is right.** Signed as that statement.

- `IsShape`: (2.1) of the source, in the order of the edge labels. `isAngled_arg` closes the step from arbitrary shapes to angles.
- `boundaries` is the right subgroup. The triangles, sides and vertices of the links give the dual cell structure: the first family makes a crossing and the opposite crossing cancel, the second is the group of the boundaries of the dual 2-cells. So the chains modulo `boundaries` are the first homology on cycles, and `Spans` says that `S` generates H₁ of all links together.
- The limit is stated correctly. Definition 2.4 asks for `2k` *simple* closed curves with `H = 0` that span. "Equations imply complete" is proved for every spanning family, so also for the source's. "Complete implies equations" gives spanning curves with `H = 0`, but not that they can be taken simple, or `2k` in number.
- The text on "complete" says what is needed.
- **One contradiction to remove:** `Angled/Statement.lean` still calls `futer_gueritaud_proposition_2_5` "the whole proposition". It should say what the label says.

To finish 2.5: a simple closed normal curve that is not a boundary has total turning 0 on a flat torus, by the combinatorial Gauss–Bonnet formula for the annulus that is left when the torus is cut along the curve. With `CompletenessEquations` this gives `H = 0` on every such curve, so the source's form follows for any two simple curves that generate the homology.

Compiled here with `-DautoImplicit=false`: all files that changed since 083ea63db6. 259 theorems of the `Angled` files use only propext, Classical.choice and Quot.sound. The ratchets were not run here.

2026-12-27: head 81003e8ea2cf8224c715043db3c2faa29baf4dea. After the signature at 865a9f3049 only proofs changed: `linear_eq_zero` and `exists_lattice_basis` use the real and imaginary part in place of a linear map. Waits for the owner's card; issue 20138.

PR 20313 opened 2026-12-27 after the owner's approval on the card; head 81003e8ea2, label `ready-to-merge`.

Merged: PR 20313 (`26089ffbd7`).
