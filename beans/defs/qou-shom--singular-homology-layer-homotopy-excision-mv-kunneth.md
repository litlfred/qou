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
updated_at: 2026-12-30T00:01:49Z
targets:
    - 'prop:euler-char-stability'
    - 'lem:unit-tangent-euler-number'
parent: qou-pcit
---

Shared Lean core for the two statements that stay cited after qou-e4fb and qou-n0wz closed on their finite models: the multiplicativity of the Euler characteristic for the smooth sphere bundle in `prop:euler-char-stability` (via Mayer–Vietoris over a finite trivialising cover), and the Euler number of the tangent bundle of a smooth closed surface in `lem:unit-tangent-euler-number` (via the Gysin sequence). Route comparison: `/mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/ALLOCATION.md`, section "Route comparison for the triangulation row". Mathlib defines singular homology but proves none of these.

Claimed 2026-12-22T23:46:34Z by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/singular-homotopy-invariance`.

## Steps
- [x] A simplicial homotopy gives a chain homotopy (`MathlibExt/SimplicialHomotopyChain.lean`, May Prop. 5.3).
- [x] Homotopic maps induce chain homotopic singular chain maps and equal maps on singular homology, any coefficients in a preadditive category with coproducts (`MathlibExt/SingularHomotopyInvariance.lean`).
- [x] Barycentric subdivision, small chains (Hatcher 2.21) and the Mayer–Vietoris short exact sequence, for any affine simplicial set and sieves (`MathlibExt/SingularSubdivision.lean`, `SmallSingularChains.lean`, `SmallChainsRetraction.lean`, `MayerVietorisChains.lean`); singular instance and the Lebesgue number lemma behind the cut (`QOU/Transcendental/MathlibExt/SingularAffine.lean`, `SingularLebesgue.lean`). PR #17821.
- [x] Euler characteristic by module length, additive in short exact sequences (`MathlibExt/EulerCharExactSequence.lean`). PR #17821.
- [x] χ(A ∪ B) = χ(A) + χ(B) − χ(A ∩ B) from the Mayer–Vietoris sequence (`MathlibExt/MayerVietorisEuler.lean`, `QOU/Transcendental/MathlibExt/SingularMayerVietorisEuler.lean`). Branch `claude/mv-euler-formula`.
- [x] Bridge to Mathlib's `singularHomologyFunctor`: the chains of `singular X` are Mathlib's singular chains, and χ is a homotopy invariant (`MathlibExt/AffineSimplicialSSet.lean`, `QOU/Transcendental/MathlibExt/SingularChainsBridge.lean`). Branch `claude/singular-chains-bridge`.
- [x] χ(E) = χ(F)·χ(B) for a map with a finite cover of the base by open sets closed under intersection, each empty or contractible with homotopy-trivial preimage; finite homology derived along the way (`MathlibExt/AffineSimplicialEmbedding.lean`, `EulerCharFinite.lean`, `MayerVietorisFinite.lean`, `QOU/Transcendental/MathlibExt/SingularSubspace.lean`, `SingularOpenMayerVietoris.lean`, `SingularPoint.lean`, `FibreEulerStep.lean`, `FibreEulerBase.lean`, `FibreEuler.lean`). Branch `claude/fibre-bundle-euler`. Künneth is not needed on this route.
- [x] χ of a realised finite simplicial complex is the alternating face count; Bring's 24-vertex surface has χ = −6 in singular homology, and its tangent Chern degree equals that χ (`QOU/Transcendental/MathlibExt/EulerInclusionExclusion.lean`, `SimplicialPieceEuler.lean`, `SimplicialComplexEuler.lean`, `BringSurfaceEuler.lean`, `BringPoincareHopf.lean`; `Bring.bring_face_count`). Branch `claude/fibre-bundle-euler`.
- [x] Finite good covers from triangulations in place of Bott–Tu Thm 5.1: for a fibre bundle over a linearly triangulated base, the open stars of a fine enough subdivision give a good trivialising cover, so χ(E) = χ(F)·χ(B) (`QOU/Transcendental/MathlibExt/SimplicialPieceContractible.lean`, `FibreRestrictTrivial.lean`, `FibreEulerTriangulated.lean`). Branch `claude/good-cover-triangulation`.
- [x] Finite-dimensionality and χ for triangulated compact spaces and bundles over them (the `FinLen`/`Bdd` conclusions of `euler_simplicial` and `euler_mul_gtri`). Branch `claude/good-cover-triangulation`.
- [ ] Euler number of the unit tangent bundle of a general triangulated surface (Milnor–Stasheff Cor. 11.12), still cited.

## Done when
All steps are proved in Lean with no sorry and no new axiom, and the two smooth statements above are proved from them.
