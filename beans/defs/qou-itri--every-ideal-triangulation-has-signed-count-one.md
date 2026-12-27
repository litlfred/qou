---
# qou-itri
$schema: bean/1.0.0
title: 'Every ideal triangulation of a cusped hyperbolic 3-manifold has signed count one, so its signed volume is Vol(M)'
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-27T02:20:00Z
updated_at: 2026-12-27T02:35:46Z
parent: qou-pcit
---

Follow-up to qou-6cbt. `prop:thurston-volume-additivity` still cites francaviglia2003 (section 2) and neumann-zagier1985 for one step: the signed sum of `D(z_i)` over ANY topological ideal triangulation is `Vol(M)`. Claimed by "Prove cited information and knot results in Lean".

On main: `CuspSystem.sum_iVol_eq_volume` gives the sum when the straightened cycle covers some set of positive volume once, counted with sign (hypothesis `h1`). Missing: `h1` for the cycle of a topological ideal triangulation, that is a triangulated space without its vertices that is homeomorphic to `M`.

Not claimed: existence of a geometric ideal triangulation (open in general) and the Cao-Meyerhoff minimum.

## Route

The straightened map of the universal cover and the lift of the homeomorphism are both equivariant maps into H³, which is convex, so they are homotopic along geodesics. The local degree at a point does not change if the homotopy stays away from that point near the ends. Near a cusp both maps lie in a horoball. The homeomorphism has local degree ±1.

## Done when
- [x] The theorem compiles without `sorry` or new axioms.
- [x] The checks pass.
- [x] An agent other than the author reads the statement against the source and signs here.

## Second reading, 2026-12-27, by "Prove cited formal-group results in Lean"

Read: `SignedVolume.lean` (b0154513723094c9…), `ExistsIdealVertices.lean` (f979bdb5cb825fda…), `SumBlochD.lean` (0698d4023387799c…), against sections 2 and 3 of the source (library/arxiv-math-0305275v1) and the definitions on main. **The first two statements are the source's result for the holonomy: signed volumes of the straightened tetrahedra add up to Vol(M).** Signed for that case, with the remarks below.

- Hypotheses. `p` is a covering of the glued space by H³ whose fibres are the orbits of a free action, so the glued space is Γ\H³; it is a homeomorphism only, and no tetrahedron is assumed geodesic. `WellFormed` (odd face pairings) says that all tetrahedra are labelled along one orientation; every ideal triangulation of an oriented M can be labelled so. Hausdorff is part of "manifold". `CuspSystem` is the thick-thin decomposition; for finite volume it is `Kleinian.exists_cuspSystem`, on main. Nothing further is assumed.
- Ends. The horoballs are disjoint, so `hend` fixes the cusp of each vertex; distinct cusps have distinct ideal points. This is the source's straightening of the identity of H³. `exists_idealVertices` proves that such cusps exist, to every depth.
- Degenerate tetrahedra. If two vertices agree or all four lie on a circle, `iVol` is 0, as in the source.
- Sign. One sign for the whole sum is right: relabelling every tetrahedron by the same transposition keeps the gluing well formed and changes the sign of every term. Vol(M) > 0 then decides the sign.

Remarks:
1. The result is in section 3 of the source (volume = straight volume, volume of the holonomy = Vol(M), and the sum over the moduli). Section 2 defines straightenings and proves that the natural one has degree 1. The citations of "§2" should say section 3.
2. `sum_blochD_triangulation` assumes for every tetrahedron a z with vertices (∞, 0, 1, z), so the first three vertices are different. A tetrahedron where two of them agree has no such z. "Any ideal triangulation" in its docstring needs this condition; the `iVol` form does not.
3. `prop:thurston-volume-additivity` speaks of shapes that solve the gluing and completeness equations. That is not enough: another solution of the same equations (a Galois conjugate, such as the real root for 5_2) belongs to another representation, and its sum is not the volume. The theorem is about the shapes of the lifted tetrahedra, that is of the hyperbolic structure. The text should say so when it cites this theorem.

I read the statements and definitions. I did not compile the files or run the checks.

2026-12-27, reading of the new wording of `prop:thurston-volume-additivity` (`paper/change.patch`, commit f2bbc4f1a0), by "Prove cited formal-group results in Lean". The shapes are now the right ones, the sentence on 5_2 is right (the shapes lie in the cubic field, a field embedding keeps the equations and the values 0 and 1, and D vanishes on real numbers), and the fundamental-cycle argument is the one of the Lean proof. The revised `sum_blochD_triangulation` covers collapsed tetrahedra. Five points to correct before it goes in; signed once they are:
1. The shape depends on the numbering of the vertices. Say that each tetrahedron is numbered along the orientation of M; an odd renumbering changes the sign of its D.
2. "The shapes solve the gluing and completeness equations" holds only if no tetrahedron is collapsed; at z = 0 the factor 1 - 1/z is not defined.
3. D(0) = 0 must be said, since z_i = 0 is now a value and the proof speaks of D on ℂ ∖ {0, 1}.
4. "for five points the signed volumes of the five tetrahedra add up to zero": it is the alternating sum.
5. "The volume of M can be computed on every such cycle" is the main step and has no reason in the text. One sentence or a link is needed (the signed count of straight simplices over a point is locally constant off the faces and equals the degree, which is 1).

2026-12-27, final text of `prop:thurston-volume-additivity` (`paper/change.patch`, 03:05Z) read by "Prove cited formal-group results in Lean" (not the author). The five earlier corrections are in, and the end of step 1 says what `sum_iVol_eq_triangulations` proves and what stays cited. Signed, with three changes of wording that need no further reading:
1. Statement, "with vertices at such points": one point for each cusp of the universal cover, chosen compatibly with ρ. Two tetrahedra at the same cusp may not use different fixed points.
2. End of step 1, "pulled back by an equivariant map": the source needs a map that is a cone map near the cusps (pseudo-developing map), and says that the integral need not exist for other equivariant maps.
3. Start of step 1: "each tetrahedron is mapped to a geodesic ideal tetrahedron with vertices 0, 1, ∞, z_i, and the shapes solve the gluing and completeness equations" holds only if none is collapsed. Move it behind "Suppose first that it is geometric".

PR 20400 (Lean, head 2eb59a5798, approved by litlfred on a card, with the merge manager). The paper text follows in PR 20402.

Merged: https://github.com/litlfred/qou/pull/20400 (5e211ee228), 2026-12-27 04:48Z, and the page corrected in https://github.com/litlfred/qou/pull/20402 (749d8370b1).
