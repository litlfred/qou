import Mathlib.Analysis.InnerProductSpace.PiL2
import MathlibExt.LieCohomology.Stability

/-!
# The cohomology of `𝔤𝔩_N(ℝ)` relative to `O(N)`

Let `V` be a finite-dimensional real inner product space. The Lie algebra `End(V)` contains the
Lie algebra `𝔬(V)` of skew-adjoint endomorphisms, and the orthogonal group acts on it by
conjugation. `relCohomologyRealEquiv` computes, for `n ≤ dim V` and trivial coefficients,

  `Hⁿ(End(V), 𝔬(V), O(V); M) ≃ {functions to M from the partitions of n into distinct parts
    ≡ 1 mod 4}`.

Such partitions are the monomials of degree `n` in an exterior algebra with one generator in each
degree `1, 5, 9, …`. This is Borel's list of generators at a real place, as a count of dimensions in
each degree; the product on cohomology is not treated here.

For an isometry `V → V'` and `n ≤ dim V`, restriction from `V'` to `V` is an isomorphism
(`relMapRealEquiv`), so the cohomology in degree `n` does not depend on `N ≥ n`.

Archimedean step: T3 relCohomologyRealEquiv (a real inner product space has an orthonormal basis).
Everything else is the algebraic theorem `LieCohomology.relCohomologyOrthogonalGroupEquiv`, over any
commutative ring in which `2` is invertible.

Reference: A. Borel, *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7 (1974), 235–272.
-/

set_option autoImplicit false

namespace LieCohomology

universe v w

variable (V : Type v) [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
variable (M : Type w) [AddCommGroup M] [Module ℝ M]
variable [LieRingModule (Module.End ℝ V) M] [LieModule ℝ (Module.End ℝ V) M]
variable [LieModule.IsTrivial (Module.End ℝ V) M]

/-- **The cohomology of `𝔤𝔩_N(ℝ)` relative to `O(N)`** in degree `n ≤ N`, for trivial
coefficients. -/
noncomputable def relCohomologyRealEquiv (n : ℕ) (hn : n ≤ Module.finrank ℝ V) :
    relCohomology (skewAdjointLieSubalgebra (bilinFormOfRealInner (F := V)))
        (orthogonalSymmetries M (bilinFormOfRealInner (F := V))) n ≃ₗ[ℝ]
      (DistinctOneModFour (Fintype.card (Fin n)) → M) :=
  relCohomologyOrthogonalGroupEquiv M (b := (stdOrthonormalBasis ℝ V).toBasis) (fun i j => by
      rw [OrthonormalBasis.coe_toBasis, bilinFormOfRealInner_apply_apply]
      exact orthonormal_iff_ite.mp (stdOrthonormalBasis ℝ V).orthonormal i j)
    (Fin.castLEEmb hn) (isUnit_iff_ne_zero.mpr two_ne_zero)

variable {V} {V' : Type v} [NormedAddCommGroup V'] [InnerProductSpace ℝ V']
  [FiniteDimensional ℝ V']
variable [LieRingModule (Module.End ℝ V') M] [LieModule ℝ (Module.End ℝ V') M]
variable [LieModule.IsTrivial (Module.End ℝ V') M]

/-- The inclusion `(𝔤𝔩(V), O(V)) → (𝔤𝔩(V'), O(V'))` of an isometry `V → V'`. -/
noncomputable def realInclusion (j : V →ₗᵢ[ℝ] V') :
    RelHom (skewAdjointLieSubalgebra (bilinFormOfRealInner (F := V')))
      (orthogonalSymmetries M (bilinFormOfRealInner (F := V')))
      (skewAdjointLieSubalgebra (bilinFormOfRealInner (F := V)))
      (orthogonalSymmetries M (bilinFormOfRealInner (F := V))) :=
  orthogonalInclusion (b := (stdOrthonormalBasis ℝ V).toBasis)
    (b' := (stdOrthonormalBasis ℝ V').toBasis)
    (fun i k => by
      rw [OrthonormalBasis.coe_toBasis, bilinFormOfRealInner_apply_apply]
      exact orthonormal_iff_ite.mp (stdOrthonormalBasis ℝ V).orthonormal i k)
    (fun i k => by
      rw [OrthonormalBasis.coe_toBasis, bilinFormOfRealInner_apply_apply]
      exact orthonormal_iff_ite.mp (stdOrthonormalBasis ℝ V').orthonormal i k)
    (j := j.toLinearMap) (fun x y => j.inner_map_map x y) LinearMap.id

/-- **Stability at a real place**: for `n ≤ dim V` the restriction
`Hⁿ(𝔤𝔩(V'), O(V'); M) → Hⁿ(𝔤𝔩(V), O(V); M)` is an isomorphism. -/
noncomputable def relMapRealEquiv (j : V →ₗᵢ[ℝ] V') (n : ℕ) (hn : n ≤ Module.finrank ℝ V) :
    relCohomology (skewAdjointLieSubalgebra (bilinFormOfRealInner (F := V')))
        (orthogonalSymmetries M (bilinFormOfRealInner (F := V'))) n ≃ₗ[ℝ]
      relCohomology (skewAdjointLieSubalgebra (bilinFormOfRealInner (F := V)))
        (orthogonalSymmetries M (bilinFormOfRealInner (F := V))) n :=
  LinearEquiv.ofBijective (relMap (realInclusion M j) n).hom <|
    relMap_orthogonalInclusion_bijective _ _ _ _ Function.bijective_id (Fin.castLEEmb hn)
      (Fin.castLEEmb (hn.trans (LinearMap.finrank_le_finrank_of_injective j.injective)))
      (isUnit_iff_ne_zero.mpr two_ne_zero)

end LieCohomology
