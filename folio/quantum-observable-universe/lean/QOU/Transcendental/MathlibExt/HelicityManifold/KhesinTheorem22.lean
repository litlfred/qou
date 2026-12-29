import QOU.Transcendental.MathlibExt.HelicityManifold.IsHelicityOfRelated

/-!
# The helicity of a field on a three-manifold, and its invariance: `khesin_theorem_2_2`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `khesin_theorem_2_2`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [MeasurableSpace M] [BorelSpace M] [MeasurableSpace N] [BorelSpace N]

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

/-- **Khesin's Theorem 2.2**: the helicity is preserved by a diffeomorphism that preserves the
volume form. Here `φ : M → N` is a diffeomorphism of class `C²` of three-manifolds, with boundary or
without, that takes the volume form `μ` to `μ'`; for `N = M` and `μ' = μ` it is the statement of the
source. The number `h` is the integral of `i_ξ μ ∧ α` for some potential `α` of `ξ` if and only if
it is the integral for some potential of `φ_*ξ`.

Cited result: helicity03mmj#theorem:2.2 -/
theorem khesin_theorem_2_2 [LindelofSpace M] {μ : ThreeForm I M} {ν : Measure M}
    {μ' : ThreeForm J N} {ν' : Measure N} (hν : IsVolumeMeasure μ ν) (hν' : IsVolumeMeasure μ' ν')
    (φ : M ≃ₘ^2⟮I, J⟯ N) (hμ : IsPullThree φ μ μ') (ξ : Field I M) (h : ℝ) :
    IsHelicity μ' ν' (pushField φ ξ) h ↔ IsHelicity μ ν ξ h := by
  refine ⟨isHelicity_of_related hν hν' φ hμ (pushField_apply φ ξ), fun hh => ?_⟩
  haveI : LindelofSpace N := .of_continuous_surjective φ.continuous φ.surjective
  refine isHelicity_of_related hν' hν φ.symm (fun y v => ?_) (fun y => ?_) hh
  · obtain ⟨x, rfl⟩ := φ.surjective y
    have h1 : ∀ z, z = x → ∀ w : Fin 3 → E3, μ z w = μ x w := by rintro z rfl w; rfl
    refine Eq.trans ?_ (h1 _ (φ.symm_apply_apply x) _).symm
    refine Eq.trans ?_ (hμ x _).symm
    refine congrArg (μ' (φ x)) (funext fun i => ?_)
    have h2 : ∀ z, z = x → ∀ w : E3, (mfderiv I J φ z w : E3) = mfderiv I J φ x w := by
      rintro z rfl w; rfl
    exact ((h2 _ (φ.symm_apply_apply x) _).symm.trans (mfderiv_symm_comp φ.symm (φ x) (v i))).symm
  · obtain ⟨x, rfl⟩ := φ.surjective y
    have h1 : ∀ z, z = x → (ξ z : E3) = ξ x := by rintro z rfl; rfl
    refine (h1 _ (φ.symm_apply_apply x)).trans ?_
    exact ((congrArg (fun v : E3 => (mfderiv J I φ.symm (φ x) v : E3))
      (pushField_apply φ ξ x)).trans (mfderiv_symm_comp φ x (ξ x))).symm

end

end MathlibExt.HelicityManifold
