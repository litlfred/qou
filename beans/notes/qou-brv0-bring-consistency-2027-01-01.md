# Consistency check: projection, Bring's surface, SU(2) (main 84aca990ef, 2027-01-01)

Owner, verbatim: "also double check all projection/brings/su2 work that landed to make sure consistent...."
Owner cards, 2027-01-01 (swarm manager #2), verbatim answers:
- corrections: "A Fix all (Recommended)" (one draft request, each before and after shown to the owner, nothing lands until approved)
- weak ratio: "A Pair everywhere (Recommended)" (wording only, no formula changes)
- Reeb bundle: "A Hopf bundle (Recommended)" (the two SU(2) pages say "unit tangent bundle")
- handle remark #22482: "A Approve (Recommended)" (goes to the merge manager once the Lean proof is in)

Three read-only reviews. [v] = quotation opened and/or calculation repeated by the manager; the others must be verified before editing.

## Facts
F1 B: genus 4, chi -6, {5,4}: 24 pentagons, 60 edges, 30 vertices; Aut+ = S5 (holomorphic, orientation preserving).
F2 projection to one factor of the quadric: degree 3, 12 simple branch points (icosahedron corners); A5 descends, odd permutations swap the two rulings. -6 = 3*2 - 12.
F3 z = x0/x1: degree 6, ramification 18, over the 6 roots of 16z^6+24z^5+35z^4+50z^3+35z^2+24z+16, three points over each. -6 = 6*2 - 18. Colour cubic X^3+(z+1)X^2+(z^2+z+1)X+(z^3+z^2+z+1): genus one, 3 sheets over z, those 6 simple branch points.
F4 B is smooth. Blowing up the (X,z)-plane at a branch point gives S_c = P^1, met by the cubic in ONE point. Cone vertex: B itself (self-intersection -6).
F5 UT(B) -> SU(2) has degree 0; q = 1 only. x0, x1 are pair coordinates.
F6 S5 has 20 subgroups S3: 10 permute three coordinates, 10 are twisted. Trivial centre; no transitive action on three things.

Paths: BS = folio/meqou-geometry-and-mass/brings-surface, QG = .../q-geometry, L = folio/quantum-observable-universe/lean/QOU.

## A. Resolved branch points / sheets over S_c
1. [v] BS/brings-surface-chapter-thread.md:3; BS/spectral-gauge-intro.md:3 ("resolved by exceptional divisors")
2. [v] BS/rem-mi-sw-cartan-seiberg-witten.md:5,11 (three sheets over S_c; z is constant on S_c, so X dz restricts to 0); BS/sw-periods-descartes-elliptic-intro.md:3; BS/mi-sw-abelianisation.md:10. The form and its cycles live on the z-line (BS/sw-period-residue-sum.md:1).
3. [v] folio/meqou-standard-model/mass-habiro-plancherel/reeb-exceptional-divisor.md:5
4. folio/meqou-annexes/notation/glossary-observed-value.md:9; meqou-geometry-and-mass/mechanics-of-the-aether/madelung-divisor-topology.md:2 and bar-involution-table7-data.md:5; BS/su2-bundle-sphere-trivial.md:11; BS/approach-to-exceptional-divisor.md:3,8,11 (the sextic has no real zero; the two-strand figure is the Hopf link, not hyperbolic)
5. folio/meqou-standard-model/mass-theory/borromean-quark.md:1,32-34 [v], quarks-borromean-picture.md:1, bundle-observation-intro.md:5: a link cannot lie in S^2; it lies in the S^3 over S_c (virtual-particles-exceptional-divisor.md:7)

## B. Degrees and covers
6. [v] L/BringsSurface/BringsSurfaceRoot.lean:149-159 (degree 4, ramification 14); QG/brings-is-qou.md:6, brings-is-qou.lean:421,450, brings-is-qou-verification.md:15. For z: 6 and 18. Name the map.
7. QG/brings-qou-4tuple.md:15 ("degree 3, six branch points" on B), :18 against QG/brings-qou-axiom-map.md:10 (S_p = P^1, not C^2) [v], :38 [v] (chi(S) = -6 is B's, not the bundle's)
8. [v] QG/braid-group-action.md:39 (three critical values permuted)
9. [v] BS/brings-surface-unit-circle.md:1 and 4tuple:15 (a map "lifts to" an SU(2)-bundle)
10. BS/fivefold-sheets-golden-ratio.md:1,3 [v], fivefold-affine-charts-generations.md:1, fivefold-symmetry.md:5 [v] (five sheets; "two irreducible components")
11. BS/ramified-disc-fusion-interpretation.md:1 against its own :3 [v]; BS/color-bundles.md:4,7 (X grows like z: O(1), not T*P^1, on the compact curve)

## C. Groups and symmetry
12. [v] "three copies of S3": BS/brings-curve.md:11, BS/chirality-trefoil.md:1, folio/meqou-empirics/observations/color-confinement-observation.md:9-10 (also "degree 5": the degree is 6), folio/meqou-standard-model/nuclear-interactions/q-chromaticity.md:24-40, knots-particles-confinement/force-knot-identification.md:44
13. [v] C5 "foliates without fixed points": BS/brings-smoothness.md:13, brings-smoothness-chart-regularity.md:1, docstring in brings-smoothness-resolution.lean:230. Four fixed points (descartes-proof.md:9).
14. [v] odd permutations and "the cone": BS/bring-cone-2i-action.md:5,16 (+ .ts:5); docs/audits/2026-12-07-podles-bring-galois-connection.md:111 (audits are dated records: add a correction line, do not rewrite)
15. [v] folio/meqou-standard-model/information-theory/golden-ratio-degeneration.md:60 (A5 = S5 by its centre), :32
16. [v] folio/meqou-annexes/appendix-standard-model/a5-orbital-degeneracy-fracture.md:1 (A5 as the orientation-preserving automorphisms)
17. [v] folio/meqou-foundations/braids-and-knots/holonomy-trefoil.md:17 (kernel is not central: the image is finite, B3 mod centre is infinite)
18. S5 "in SO(3)": knots-particles-confinement/inter-nucleon-channel-color-tube.md:14,70; c-from-color-flavor-swap.md:48 (see #22461)
19. [v] folio/meqou-foundations/quantum-observable-universes/categorical-reeb-brings.md:1 (an equivariant action on an irreducible is scalar; no +1/-1 split)
20. BS/archimedean-yekutieli.md:1,3 [v]: generations as pairs of branch points asserted; its own .ts note calls it open. Becomes a reading.
21. knot-particle-generation-interpretation.md:30 (weaker than SU(3) singlet); mass-archimedean-realisation/knot-operator-bring-action.md:5 (q = 1 only; see #21501); nuclear-interactions/u1-phase-tube.md:1 (no support given)

## D. Coordinates, figures, Lean carriers
22. [v] colour-tube letters: BS/color-tube-coordinates.md:5, color-tube-fibers.md:16, color-tube-interpretation.md:4,7 use the resolvents w_k; the cubic holds for x_i/x_1 - z (residual 1e-15 against 5 or more). Use two letters; keep the w_k system of color-tube-constraints.md:63. Delete [v] color-tube-constraints.md:76 (0 = 0 by its own table).
23. [v] BS/bring-fibre-q0-figure.md:5: radius 0.15 encloses two branch points (distance 0.11724). Redraw at 0.1 or less (computations/bring_chiral_fibre_figure.py:91).
24. simulators/brings_surface.html:407: draws the real Clebsch cubic, not B (B has no real points); "space-like/time-like" labels
25. [v] BS/brings-surface-example.md:17 against chi-minus-six-chain.md:19
26. folio/meqou-foundations/lifting-and-descent/localized-knot-remark.md:5 [v] (CP^1 is S^2; the knot lies in the S^3 over S_p)
27. [v] L/Foundations/CitedRatioCourantAndVol12ConjecturesFormalizationBridge.lean:383: class labelled conj:bring-equivariant-braid-labellings assumes a non-trivial homomorphism; the page's (a) says every one is trivial for n <= 9. Class color-elliptic-monodromy below it has only a braid relation.
28. L/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean:95-106: faceL/faceR never say from which side S turns. Work it out, state it in one sentence, and keep it in step with #21338 (sigma_0 left, sigma_1 inverse right).
29. meqou-annexes/notation/notation-collisions.md:23 (stale entry)

## E. Names
30. "weak ratio / weak coordinates / weak base" on Bring's x0/x1 -> "pair ratio / pair coordinates / pair base" (about 15 pages, e.g. BS/color-elliptic.md, appendix-standard-model/effective-action-details.md:3). NOT the weak force, weak SU(2), or isospin.
31. Reeb bundle = Hopf bundle (meqou-foundations quantum-observable-universes/reeb-bundle.md). lifting-and-descent/qu-to-qou-su2.md:13,37 and quantum-characteristic-classes-su2.md:11,28 say "unit tangent bundle".

## Already in hand elsewhere: do not touch
higgs-t28 (#22347, #22451); klein-bring and colour-elliptic-monodromy pages (#22392); after #22392, BS/color-tube-coords-intro.md:5 is stale.
Pages restored by #22483: take its text as the base.

Limits: about 180 pages and audits read; the rest by keyword. Proof bodies mostly not read.
