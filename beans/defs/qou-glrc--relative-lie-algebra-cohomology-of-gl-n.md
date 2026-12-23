---
# qou-glrc
$schema: bean/1.0.0
title: Relative Lie algebra cohomology of gl_N and its stable generators (part 2 of Borel's theorem)
status: completed
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T23:25:00Z
updated_at: 2026-12-23T12:25:00Z
parent: qou-g7f9
---

Item 3 of the list on qou-g7f9 (issue #17599). Claimed by the project thread "Prove relative Lie algebra cohomology of gl_N", session https://claude.ai/code/session_01Qmmkt58fxQokeNbxHXTQA6, branch `claude/project-thread-uq78o9`.

## Done when

All in Lean, no sorry, no new axioms, stated as generally as they hold, compatible with gl_N -> gl_{N+1}:

- [x] H^n(L, K, S; M) for any Lie algebra over any commutative ring, any module, relative to a subalgebra K and symmetries S (a group action, for instance), with functoriality.
- [x] Symmetric pair L = K + P, trivial coefficients: the relative differential is zero and H^n is the module of K- and S-invariant alternating maps P^n -> M. Any commutative ring.
- [x] gl(V)-invariant multilinear maps End(V)^n -> M for n <= rank V are exactly the combinations of the n! trace monomials, uniquely. Any commutative ring.
- Dropped (the lead needs dimensions only): the trace monomial of a permutation as a product over its cycles.
- [x] Alternating invariants in the stable range: one for each partition of n into distinct odd parts (as a module, any commutative ring, coefficients without 2-torsion).
- Dropped (the lead needs dimensions only, Milnor-Moore gives the ranks): the cup product and named generators.
- [x] Complex place, as a module: H^n(gl_N(C), u(N), U(N); M) for n <= N and a complex M is the functions from the partitions of n into distinct odd parts to M. Proved for the fixed points of any semilinear Lie involution over a quadratic ring extension.
- Not needed: complex place with real coefficients (the lead works with coefficients C).
- [x] Orthogonal invariants of symmetric endomorphisms in the stable range.
- [x] Real place: gl_N(R) relative to O(N), as a module: partitions of n into distinct parts congruent to 1 mod 4.
- [x] Stability: restriction along gl_N -> gl_{N+1} is an isomorphism in the stable range.
- [x] Product formula for (prod g_v, prod K_v), and the passage to g^1, the kernel of the weighted sum of traces (asked for by the lead thread).

## 2026-12-22 — first slice

`MathlibExt/LieCohomology/`: `ChevalleyEilenberg.lean`, `Relative.lean`, `SymmetricPair.lean`, `EndInvariants.lean`. Main declarations: `LieCohomology.d_apply`, `d_d`, `relCohomology`, `relMap`, `IsSymmetricPair.relCohomologyEquivInvForms`, `invariantEquiv`. Axioms: propext, Classical.choice, Quot.sound. This does not yet give the generators, so the task is not finished.

## 2026-12-22 — slices 4 and 5 (head 819161e55f)

`AlternatingInvariants.lean` (`altInvariantEquivPartition`), `FormDescent.lean`, `SemilinearInvolution.lean` (`relCohomologyEndEquiv`), `QOU/Transcendental/MathlibExt/LieCohomologyComplexPlace.lean` (`relCohomologyComplexEquiv`). All eight files compile, standard axioms only. This is a statement about modules: it does not give the product, so no exterior algebra yet.

Plan for the real place, over any commutative ring with 2 invertible, n <= rank V, aiming at one free parameter for each partition of n into distinct parts congruent to 1 mod 4:
1. A function F of labels w : beta -> iota, |beta| <= 2|iota|, invariant under o(N) and sign changes, is determined by the w whose fibres have 0 or 2 elements: replace one label in a fibre of size >= 4 by an unused one (induct on the number of labels used).
2. For labels (p, q) with all fibres 0 or 2, Hall's theorem picks one endpoint of each edge injectively, so after flips q = p o sigma.
3. c(sigma) = f(S(e a, e sigma a)), S(i,j) = E_ij + E_ji, is a sign-twisted class function that does not change when single cycles are inverted. Inverting a cycle of length k = 3 mod 4 is conjugation by an odd permutation, so those vanish.
4. Restricting the gl-invariants to symmetric endomorphisms gives c(sigma) = 2^(number of cycles) m(sigma), hence surjectivity.

## 2026-12-23 — slices 6 to 10 (head 96af1a592b), the interface the lead asked for

Final statements, in `QOU/Transcendental/MathlibExt/LieCohomologyPlaces/`, for finitely many real spaces V v and complex spaces W w of dimension at least N, coefficients in a finite-dimensional complex vector space M with trivial action, all n <= N:

- `finrank_relCohomology_places` (`Dimension.lean`): dim_C H^n(g, K; M) = coeff n (placesSeries r1 r2 N) * dim_C M, with placesSeries = (prod_i (1 + X^(4i+1)))^r1 (prod_i (1 + X^(2i+1)))^r2.
- `finrank_relCohomology_normOne` (`NormOne.lean`): the same for g^1, the kernel of sum tr X_v + 2 sum Re tr Y_w, with normOneSeries = (1+X)^(r1+r2-1) (prod_i (1 + X^(4i+5)))^r1 (prod_i (1 + X^(2i+3)))^r2. Needs N > 0 and at least one place.

Both also give finite dimension. The algebra behind them is in `MathlibExt/LieCohomology/`: `Kunneth`, `KunnethInvariants`, `PairCount`, `ProductPair`, `UnimodularPair` (splitting off a trace form, any commutative ring), `PairDimension`, `PartitionSeries`, `PlaceCount`, `TraceForm`; stability in `Stability`. Axioms: propext, Classical.choice, Quot.sound. Lint and KG check pass.

## 2026-12-23 — slices 11 to 13 (head 77d08bf1a2), asked for by the lead

- `MathlibExt/FreeGradedCommutative.lean`: `isFreeSeries`, the Hilbert series of a free graded-commutative algebra, over any commutative ring with 2 invertible (monomial basis in `SignedMonomialBasis.lean`, counting in `SignedMonomialSeries.lean`).
- `MathlibExt/LieCohomology/BorelCount.lean`: `finrank_eq_stableDim`, Borel's ranks of the generators when the graded ranks are the coefficients of normOneSeries.
- `QOU/Transcendental/MathlibExt/UnitaryFormCount.lean` and its folder: `finrank_invAlt_places`, `finrank_basicAlt_places`, the real dimensions of the unitary-invariant forms on the self-adjoint elements of prod End(V i), and of those that vanish on the real scalars.

Axioms: propext, Classical.choice, Quot.sound. Lint and KG check pass.

## 2026-12-23 — PR 17904, and slices 14 and 15

- https://github.com/litlfred/qou/pull/17904 holds slices 1 to 10 and Borel's ranks (thirty Lean files). The owner answered the card "Open it, merge when checks pass" (DR-1987).
- The slice 13 files moved from `QOU/Transcendental/MathlibExt/UnitaryFormCount*` to `MathlibExt/LieCohomology/UnitaryFormCount*`: the per-theorem audit counts a theorem with no transcendental step as debt there. `HasCount.lean` binds one `RCLike` field, with an entry in `docs/audits/base-ring-exceptions.json`.
- Slice 14, in `MathlibExt/LieCohomology/`: `IsCasimirFamily.formD_formDelta` and `formDelta_formD_zero` (Kuga's lemma, any commutative ring); `IsTraceFrame.lie_eq_zero_of_casimir` (Matsushima's vanishing theorem over an ordered commutative ring); `lie_eq_zero_of_casimir_places` (the same for prod End(V i) over real and complex places, with 4n < dim V i + 2 and 4n < 2 dim V i).
- Slice 15, `MathlibExt/MilnorMooreFree.lean`: `GradedBialgebra.isFreeOn_primitive` and `isFreeSeries_primitive`. A graded commutative connected cocommutative bialgebra over a commutative ring containing the rationals is free on its primitive elements. Uses #17867, now on main.

Axioms: propext, Classical.choice, Quot.sound. No sorry. Slices 11 to 15 are not in a pull request yet.

## 2026-12-23 — slices 16 and 17

- Slice 16, in `MathlibExt/LieCohomology/`: `LabelParity`, `DerDetermines`, `UnitaryInvariance`. An alternating form of degree q on the symmetric matrices that is killed by so(N) is invariant under all of O(N) when 2q < N (`derDetermines_herm_symmetric`); the same over a product of real, complex and quadratic places (`derDetermines_unitary_pi`, `compLinearMap_unitary_eq`).
- Slice 17, `QOU/Transcendental/MathlibExt/HomogeneousRepresentation` and its folder, and `MathlibExt/HomogeneousRegular.lean`: the representation of G on Lp(G/L) is strongly continuous (1 <= p < oo) and orthogonal for p = 2; smoothed vectors have smooth representatives given at every point by the integral, and the Lie algebra acts by differentiation (`exists_smooth_representative`, for G the units of a finite-dimensional real algebra, any subgroup L, G not assumed unimodular); integration by parts (`inner_lieHom_of_fderiv`); the bound of the integral over a compact set of G by the Lp norm (`exists_integral_orbit_le`).

Axioms: propext, Classical.choice, Quot.sound. No sorry. Slices 11 to 17 are not in a pull request yet. Slice 17 imports the files `SmoothVectors*` of the de Rham work (qou-drmc), which are not on main. Until then the commits are only in git bundles in the project files, `borel-rank-lean/slices-12-16.bundle` and `borel-rank-lean/slice-17/slice17.bundle`.

## 2026-12-23 — PR 17904 merged; homotopy groups of Kan complexes

- PR 17904 is on main (9daf5f77fe). Branch `claude/project-thread-uq78o9` at bb1d0b744e holds slices 11 to 16 and the imports in `QOU.lean`; lint, KG, deletion guard and strangler checks pass. A card for that pull request and the one for slice 17 waits for the owner.
- For the rational Hurewicz step (list A of the Milnor-Moore plan, items A1 and A2), local branch `kan-homotopy`, bundle in the project files, `borel-rank-lean/kan/`: `MathlibExt/KanComplex/HomotopyGroup.lean` (`SSet.KanPi`, a group, commutative from degree 2), `FaceRelation.lean` (`SSet.KanPi.prod_faces`, the homotopy addition theorem), `HurewiczReduced.lean` (`SSet.Hurewicz.homologyEquiv`: for a Kan complex with one simplex of dimension m - 1, m >= 2, cycles modulo boundaries of degree m with coefficients in any ring k are k tensor pi_m).
- Not done there: the reduction of an (m-1)-connected Kan complex to that case, m = 1 with abelian pi_1, `HornFilling` from Mathlib's `KanComplex`, and the long exact sequence for a free action of a simplicial group.

## 2026-12-23 — Hurewicz and rational Whitehead for Kan complexes; slice 18

Local branches, only in git bundles in the project files, `borel-rank-lean/`. None is in a pull request.

- `kan/kan-homology.bundle` (branch `kan-homology`, on `claude/project-thread-zdegiz` and `claude/project-thread-7txkb2`), all in `MathlibExt/KanComplex/` unless named:
  - `Hurewicz` (`SSet.hurewicz_bijective`, any ring, every connected Kan complex with pi_1 .. pi_(m-1) = 0, m >= 2), `Fibration` (long exact sequence), `SimplicialGroup` (Moore's theorem, principal fibrations).
  - `PrincipalHomology`, `PrincipalComparison`: `IsPrincipal.bijective_of_quotient` (comparison over a homomorphism of simplicial groups), `IsPrincipal.bijective_quotient` (descent). Commutative semisimple coefficients.
  - `EilenbergMacLane`, `EilenbergMacLaneHomotopy`, `EilenbergMacLaneHomology`: K(A, m) by cocycles; `EM.bijective_map`: torsion kernel and cokernel give an isomorphism on rational homology, m > 0.
  - `KillHomotopy`, `RationalWhitehead`: `SSet.bijective_pi_of_homology`. A map of simply connected Kan complexes that is an isomorphism on homology with coefficients in a commutative semisimple Q-algebra k is one on k tensor pi_j, j >= 2. It replaces items A6 and A7 of the Milnor-Moore plan.
  - `MathlibExt/`: `HomologyOfCycles`, `ResolutionHomology`, `FibrePowers`, `ResolutionComparison`, `ProductHomology`, `TorsionQuotient`, `TorsionIso`.
- `bridge/slice18.bundle`: the step from the counts at the places to `HermitianSquares.unitaryInvariants`, on main.

  - A9 of the Milnor-Moore plan: `MathlibExt/SimplicialModuleHomology` (`SimplicialModule.exists_homologyMap_eq`, `exists_homology`).
  - A11: `MathlibExt/PrimitiveElementary` (`KTheory.primitiveHomologyEquiv`): for n >= 2 the primitive parts of H_n(E(R); k) and H_n(GL(R); k) agree, every ring R, k a commutative semisimple Q-algebra. It rests on `KanComplex/GroupExtension` and `GroupExtensionHomology` (extensions with the same quotient), `HomologyConjugate` (`homologyMap_eq_of_conj`), `BlockEmbedding` (`exists_blockSum_conj`: block sums along two injections are conjugate on finite sets by an element of E(R)), `PrimitiveProduct`, `PrimitiveExtension`, `FreeSubgroupFiniteIndex`.

Axioms: propext, Classical.choice, Quot.sound. No sorry. `kan-homology` at 7ed8168df8 passes lint, the KG check and the strangler ratchets (against its base branches). `KanComplex/FiniteCovering` proves conjugation invariance and the finite index step by homotopies and a transfer on simplices, so no equality of group elements is decided. Slice 18 is on `claude/project-thread-uq78o9` (30d9438311), which passes lint, KG and strangler; `counts_placeField` became `LieCohomology.counts_sum`. Slice 17 (362c78b6e5): KG passes; the strangler finds three crossings, none in its own 20 files, all in files of the de Rham branch.

## 2026-12-23 — everything on main

The owner answered the lead's card with "Open all, merge when green" (DR-2235).

- https://github.com/litlfred/qou/pull/18099: slices 11 to 16 and 18. Following the owner's rule "If a proof is over a field, reprove COMMRING r", the results at the places are over commutative rings: `LieCohomology.IsPlace`, `hasCount_places`, `mem_invAlt_places`, `lie_eq_zero_of_casimir_places` (ordered commutative ring), `finrank_invAlt_places` and `finrank_basicAlt_places` (principal ideal domain), and `StarAlgebraPair.lean` for the relative cohomology. The real and complex numbers are examples in `QOU/Transcendental/MathlibExt/LieCohomologyPlaces/Archimedean.lean`. The base-ring exception for `HasCount.lean` is gone. These names replace the ones in the older notes above.
- https://github.com/litlfred/qou/pull/18173: slice 17.
- https://github.com/litlfred/qou/pull/18237: the 35 files on Kan complexes and the primitive homology of E(R) and GL(R).

The change from commutative semisimple rings to all commutative Q-algebras in the Kan files is in https://github.com/litlfred/qou/pull/18246, of the thread on the plus construction. Nothing is left for this bean.
