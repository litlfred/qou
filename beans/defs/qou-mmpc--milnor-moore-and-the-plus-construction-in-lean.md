---
# qou-mmpc
$schema: bean/1.0.0
title: "Prove Milnor–Moore and Quillen's plus construction in Lean (part 7 of Borel, qou-g7f9)"
status: completed
type: task
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T23:14:00Z
updated_at: 2026-12-23T16:08:00Z
parent: qou-g7f9
---

Part 7 of the list on qou-g7f9. Issue #17599.

## Claimed
Session https://claude.ai/code/session_01Qmmkt8Qr87Pu1VXUdRF7iM, project thread "Prove Milnor–Moore and the plus construction", branch `claude/project-thread-zdegiz`. Owner card before any math PR.

## Definition agreed with the lead thread (2026-12-22)
For a perfect normal subgroup N of G: an acyclic group A with a homomorphism onto N, and BG⁺ = BG with the cone on BA glued on, along a mapping cylinder. K_n(R) = π_n(BGL(R)⁺) with N = E(R), n ≥ 1, R any ring.

## Slices
1. The logarithm of a comonoid map is primitive, in any braided preadditive monoidal category, without division. Proved on the branch: `MathlibExt/TruncatedLog.lean`, `MathlibExt/PrimitiveLogarithm.lean`. The local form (`isPrimitiveHom_comp_convLog`) is the one to use for coalgebras that are only locally conilpotent.
2. The acyclic group A. Proved on the branch: `MathlibExt/FreeGroupHomology.lean` (H_n of a free group vanishes for n ≥ 2, any coefficients), `MathlibExt/GroupHomologyDirectedColimit.lean`, `MathlibExt/AcyclicCover.lean` (for every group P a functorial acyclic group whose image in P is the largest perfect subgroup). Stacked on PR #17747.
3. The structure theorem: a conilpotent cocommutative Hopf algebra over a ℚ-algebra is the enveloping algebra of its primitives.
4. The space BG⁺, π_1 = G/N, the homology isomorphism, the universal property; K_1 agrees with KTheory.KOne.
5. The Künneth isomorphism for group homology, and K_n(R) ⊗ ℚ ≃ KTheory.RationalK R n, natural in R (rational Hurewicz for H-spaces).

## State 2026-12-23
- Slice 3 proved, on the branch `claude/project-thread-zdegiz` at d53a35c942 (main merged in, #17747 is merged): `MathlibExt/TruncatedExpLog.lean`, `ConvolutionAlgebra.lean`, `ColorBialgebra.lean`, `MilnorMoore.lean`. Any commutative ring containing ℚ, any commutation factor; corollaries `Bialgebra.lift_primitiveLie_bijective` and `GradedBialgebra.fromEnveloping_bijective`. No PBW, no flatness. No sorry; axioms propext, Classical.choice, Quot.sound.
- PR #17867 (slices 1 to 3), owner's card answered "Open it, merge when green"; handed to the merge steward at d53a35c942.
- The Hilbert series of the enveloping algebra is taken by the relative Lie algebra cohomology thread (form agreed: `IsFreeSeries`).
- Slice 4a, definitions only, not pushed to the branch: `MathlibExt/PlusConstruction.lean` (BG, mapping cone, plusSpace, functoriality in the group, range of the acyclic cover of GL(R) is E(R), `KTheory.KGroupSucc`). Git bundle at /mnt/project-files/milnor-moore/slice4a.bundle, on top of d53a35c942.
- Not proved: π_1 = G/N, the homology isomorphism, the universal property, K_1 agreement, functoriality in R, Künneth, the rational Hurewicz theorem for H-spaces.
- Slice 4 needs van Kampen for the glued space and π_1(BG) = G; neither was found in the pinned Mathlib. An alternative to weigh with the lead thread: a simplicial-group model, where homotopy groups are homology of the Moore complex. It would change the agreed definition.

## Agreed with the lead thread (2026-12-23)
- The topological definition of K_n(R) stays the official one. A simplicial group may be used inside proofs only if the comparison is proved. If the topological route proves far more expensive at the rational Hurewicz step, stop and send the lead both lists of missing lemmas; changing the definition is the owner's decision, on a card.
- The lead needs only the groups: K_n(R) functorial in R, and for n ≥ 1 a natural isomorphism K_n(R) ⊗ ℚ ≅ RationalK. Borel uses n ≥ 2, so K_1 agreement can come last.
- For functoriality in R, use `mapUnits` and `kOneMap` from PR #17813. For π_1(BG) = G, try the covering EG → BG; lifting theory in the pinned Mathlib is unchecked.

## Done when
K_n(R) is defined as above and the isomorphism of slice 5 is a Lean theorem, with no sorry and no new axioms.

## State 2026-12-23, 03:00 UTC

- PR #17867 (Milnor–Moore) is merged.
- Branch claude/project-thread-zdegiz at 194a4c381a, no PR yet, owner's card posted. Ten new files, no sorry:
  PlusConstruction, HigherKGroup (K_(n+1)(R), functorial in R), AcyclicModels, SimplicialChains
  (homotopy invariance for simplicial sets), SingularChains (homotopy invariance), Subdivision,
  SubdivisionMesh, SmallChains (`TopCat.isIso_homologyMap_small`), ConeAcyclic, ExcisionGluing
  (`TopCat.isIso_homologyMap_of_cover`).
- The topological definition stays. Plan and lists of missing lemmas:
  /mnt/project-files/milnor-moore/rational-hurewicz-plan.md.
- Künneth and the Wang comparison are done by the K(O_F) thread (bean qou-kofk).

Next: for every simplicial set K, H(K) ≅ H(|K|). Sketch, nothing proved yet:
1. Points of |K|: define functions on |K| with values in an indiscrete space through the adjunction.
   Every point is [x, t]; normal form (nondegenerate y, interior point) by
   `SSet.unique_nonDegenerate_dim/_simplex/_map`.
2. A set in |K| is closed iff its preimages under all characteristic maps are closed (maps to the
   Sierpinski space). So |A| → |K| is a closed embedding for a subcomplex A, points are closed, and a
   compact set lies in the realization of a finite subcomplex.
3. Attach one nondegenerate simplex: compare S(|F'|)/S(|F|) with S(Δ)/S(∂Δ) by excision, five lemma.
4. Directed union over the finite subcomplexes.
Then H(BP) ≅ H(BP⁺) by `isIso_homologyMap_of_cover`, since H(BA) is that of a point.

## State 2026-12-23, 03:40 UTC

- Slice 4c is proved. Branch claude/project-thread-zdegiz at 307c494bc0, no PR yet; revised owner's card posted.
  21 new files. New since 194a4c381a: RealizationPoints, RealizationNormalForm, RealizationTopology,
  RelativeChains, RealizationAttach, RealizationHomology, RealizationFinite, RealizationComparison
  (`SSet.quasiIso_compare`: H(K) = H(|K|), any ring), MappingConeHomology
  (`TopCat.mappingCone.quasiIso_incl`), NerveChains (`groupHomology.nerveIso`), PlusHomology
  (`plusSpace.quasiIso_incl`, `plusSpace.homologyIso`, natural in P, any commutative ring).
- Overlap: bean qou-shom put homotopy invariance (for Mathlib's singular chain complex) and small chains
  (for its own AffineSimplicial complexes) on main. The complexes differ, so nothing was replaced yet.
- Items A1 and A2 of the plan (Kan complexes, integral Hurewicz) are taken by the thread on relative Lie
  algebra cohomology. Kuenneth and the extension of AcyclicModels.lean: the K(O_F) thread.
- Here: B5, B6, B7, the product on H(GL(R)) from A12, A8.

Plan for B5 (pi_1(BP+) = 1 for P perfect), nothing proved yet:
1. If a set of path classes is closed under composition and contains every path inside a member of an open
   cover, it contains all path classes (Lebesgue number, uniqueness of path classes in the interval).
2. In |K| every path class is a product of classes of paths inside one simplex: attach one simplex
   (`IsAttach`: punctured part and open cell), finite subcomplexes, compactness.
3. So pi_1(BP) is generated by the edges [g]; in the cone the edges from the acyclic cover die, and the
   acyclic cover maps onto P.

## State 2026-12-23, 03:30 UTC (time of the machine)

- B5 is proved, not pushed: `plusSpace.simplyConnectedSpace` (P perfect implies BP+ simply connected).
  Files PathGeneration, RealizationPaths (`SSet.path_induction`), PathClass, EdgeLoops
  (`SSet.exists_section`), ConeSimplyConnected, and a refactoring of RealizationFinite
  (`SSet.attach_induction`) and RealizationComparison (`exists_finite_lift`).
  Bundle /mnt/project-files/milnor-moore/simply-connected.bundle, on top of 307c494bc0.
- Do not push these while the card or the PR for 307c494bc0 is open.
- Next: B7 (BE(R)+ to BGL(R)+ is an isomorphism on pi_n, n >= 2), B6 (cubes against simplices), the
  product on H(GL(R)), A8.

## State 2026-12-23, 05:50 UTC

All slices are proved, for every ring R, without sorry, with only propext, Classical.choice and Quot.sound:
- `KTheory.kOneEquiv`: K_1(R) = pi_1(BGL(R)+) is GL(R)/E(R); natural (`kOneEquiv_naturality`).
- `KTheory.rationalKEquiv`: K_(n+2)(R) tensor Q is the primitive part of H_(n+2)(GL(R); Q); natural
  (`kHurewicz_naturality`).
- `KTheory.BlockGroup.product`, `isGradedCocommBialgebra`: H(GL(R)) and H(E(R)) as graded commutative bialgebras.

Where the code is:
- First request: 37 topology files, branch claude/project-thread-zdegiz at 3632b0ddb2. No PR yet; owner's card open.
- Second request: 27 files, local branch local/kan at 7a6b31cf0c, only in
  /mnt/project-files/milnor-moore/bundle/k-theory-hurewicz.bundle. It must wait until the 34 files of the
  thread on relative Lie algebra cohomology and the Kuenneth files of the K(O_F) thread are on main.
  Leave the 14 lattice files of the K(O_F) thread out of it.
- strangler-ratchet-diff: 33 crossings per theorem in QOU/Transcendental (about 310 units in the first
  request, 115 in the second) need the owner's admission. Two more (local-classical, BlockEmbedding and
  HomologyConjugate) belong to the other thread's files.

Left: the PRs, and the imports in QOU.lean. Borel's theorem itself is the parent bean qou-g7f9.

## State 2026-12-23, 08:10 UTC

- Card answered by litlfred at 07:14 UTC: "Open both, merge when green".
- First request: PR #18097 (one archimedean theorem per file, no ratchet grows). With the merge steward.
- Ruling of 07:17 UTC, "If a proof is over a field, reprove COMMRING r". The second part no longer needs a
  semisimple ring: `KTheory.bijOn_kHurewicz` and `kPrimitiveEquiv` hold for every commutative Q-algebra k
  (false over Z). Tools: `ChainTensor.IsSplit`, `SSet.SplitChains` (SplitChains.lean), change of coefficients
  and `SSet.hurewiczTensor_of_rat` (HurewiczBaseChange.lean), `Coalgebra.injective_of_primitive` for flat
  modules over any commutative ring.
- Second request: branch local/split, only in
  /mnt/project-files/milnor-moore/bundle/k-theory-part2.bundle. Waits for PR #18097, the 35 Kan files of the
  thread on relative Lie algebra cohomology and the Kuenneth files of PR #18131. The bundle also holds the
  other threads' files as they were; ours to propose are listed in /mnt/project-files/milnor-moore/bundle/part2-files.txt.

## Done, 2026-12-23

Both requests are on main: PR #18097 (07 to 08 UTC work, merged 08:51 UTC) and PR #18246 (merged 15:06 UTC).
K_n(R) is defined for every ring R; `KTheory.kPrimitiveEquiv` gives K_n(R) tensor k as the primitive part of
H_n(GL(R); k) for n >= 2 and every commutative Q-algebra k; `rationalKEquiv` is the case k = Q;
`kHurewicz_naturality` is naturality in R; `kOneEquiv` is K_1. No sorry, no new axioms.
Still over a semisimple quotient of Q: `RationalHurewicz.lean`, VectorChains, VectorEigen. They are steps in the
proof over Q; `SSet.hurewiczTensor_of_rat` extends the result to every commutative Q-algebra.
