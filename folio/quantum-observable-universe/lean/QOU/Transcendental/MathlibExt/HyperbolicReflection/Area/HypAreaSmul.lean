import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.RingTheory.Norm.Transitivity
import Mathlib.RingTheory.Complex
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.LinearAlgebra.Complex.Determinant
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.DetMulReal

/-!
# Hyperbolic area is invariant under Möbius transformations and reflections

Archimedean step: T3 `hypArea_smul`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory

/-- **Hyperbolic area is invariant** under matrices of determinant `1` or `-1`. -/
theorem hypArea_smul (g : GL (Fin 2) ℝ) (hg : |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1) {D : Set ℍ}
    (hD : MeasurableSet (((↑) : ℍ → ℂ) '' D)) : hypArea ((g • ·) '' D) = hypArea D := by
  have hden : ∀ z : ℍ, denom g z ≠ 0 := fun z => denom_ne_zero g z
  let H : ℂ → ℂ := fun z => num g z / denom g z
  let d : ℂ → ℂ := fun z => (g 0 0 * denom g z - num g z * g 1 0) / denom g z ^ 2
  have hH : ∀ z : ℍ, HasDerivAt H (d z) z := by
    intro z
    have h1 : HasDerivAt (num g) (g 0 0 : ℂ) z := by
      have := ((hasDerivAt_id (z : ℂ)).const_mul (g 0 0 : ℂ)).add_const (g 0 1 : ℂ)
      rw [mul_one] at this; exact this
    have h2 : HasDerivAt (denom g) (g 1 0 : ℂ) z := by
      have := ((hasDerivAt_id (z : ℂ)).const_mul (g 1 0 : ℂ)).add_const (g 1 1 : ℂ)
      rw [mul_one] at this; exact this
    exact h1.div h2 (hden z)
  have hdn : ∀ z : ℍ, Complex.normSq (d z) = (Complex.normSq (denom g z) ^ 2)⁻¹ := by
    intro z
    have h1 : (g 0 0 * denom g z - num g z * g 1 0 : ℂ) =
        ((g 0 0 * g 1 1 - g 0 1 * g 1 0 : ℝ) : ℂ) := by
      simp only [num, denom]; push_cast; ring
    simp only [d]
    rw [h1, map_div₀, map_pow, Complex.normSq_ofReal, ← sq, ← sq_abs, hg, one_pow, one_div]
  let F : ℂ → ℂ := fun z => σ g (H z)
  have hF : ∃ F' : ℂ → ℂ →L[ℝ] ℂ, ∀ z : ℍ, HasFDerivAt F (F' z) z ∧
      |(F' z).det| = (Complex.normSq (denom g z) ^ 2)⁻¹ := by
    have h1 : ∀ z : ℍ, HasFDerivAt H
        ((ContinuousLinearMap.toSpanSingleton ℂ (d z)).restrictScalars ℝ : ℂ →L[ℝ] ℂ) z := by
      intro z
      exact (hH z).hasFDerivAt.restrictScalars ℝ
    by_cases h0 : 0 < g.det.val
    · refine ⟨fun z => (ContinuousLinearMap.toSpanSingleton ℂ (d z)).restrictScalars ℝ, fun z =>
        ⟨?_, ?_⟩⟩
      · have : F = H := by ext1 z; simp only [F, σ, if_pos h0]; rfl
        rw [this]; exact h1 z
      · rw [det_mul_real, hdn, abs_of_nonneg (by positivity)]
    · refine ⟨fun z => (Complex.conjCLE : ℂ →L[ℝ] ℂ).comp
        ((ContinuousLinearMap.toSpanSingleton ℂ (d z)).restrictScalars ℝ), fun z => ⟨?_, ?_⟩⟩
      · have : F = Complex.conjCLE ∘ H := by ext1 z; simp only [F, σ, if_neg h0]; rfl
        rw [this]; exact Complex.conjCLE.hasFDerivAt.comp _ (h1 z)
      · have h2 : ((Complex.conjCLE : ℂ →L[ℝ] ℂ).comp
          ((ContinuousLinearMap.toSpanSingleton ℂ (d z)).restrictScalars ℝ)).det =
          LinearMap.det Complex.conjAe.toLinearMap *
            ((ContinuousLinearMap.toSpanSingleton ℂ (d z)).restrictScalars ℝ : ℂ →L[ℝ] ℂ).det :=
          LinearMap.det_comp _ _
        rw [h2, Complex.det_conjAe, det_mul_real, hdn, neg_one_mul, abs_neg,
          abs_of_nonneg (by positivity)]
  obtain ⟨F', hF'⟩ := hF
  have hFc : ∀ z : ℍ, F z = (g • z : ℍ) := fun z => (coe_smul g z).symm
  have himg : ((↑) : ℍ → ℂ) '' ((g • ·) '' D) = F '' (((↑) : ℍ → ℂ) '' D) := by
    rw [Set.image_image, Set.image_image]
    exact Set.image_congr fun z _ => (hFc z).symm
  rw [hypArea, himg, lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hD (f' := F')
    (by rintro _ ⟨z, _, rfl⟩; exact (hF' z).1.hasFDerivWithinAt)
    (by
      rintro _ ⟨z, _, rfl⟩ _ ⟨z', _, rfl⟩ h1
      rw [hFc, hFc] at h1
      have h2 : g • z = g • z' := UpperHalfPlane.ext h1
      rw [MulAction.injective g h2])]
  refine setLIntegral_congr_fun hD ?_
  rintro _ ⟨z, _, rfl⟩
  dsimp only
  have h1 := Complex.normSq_pos.2 (hden z)
  have h2 : g.det.val = g 0 0 * g 1 1 - g 0 1 * g 1 0 := by
    rw [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_fin_two]
  rw [(hF' z).2, hFc, coe_im, im_smul_eq_div_normSq, h2, hg, one_mul,
    ← ENNReal.ofReal_mul (by positivity), coe_im]
  congr 1
  have := z.im_pos
  field_simp

end MathlibExt.UpperHalfPlaneWall
