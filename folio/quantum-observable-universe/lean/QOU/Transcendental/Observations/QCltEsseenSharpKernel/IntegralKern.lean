import QOU.Transcendental.Observations.QCltEsseenSharpKernel.IntegrableKern

/-!
# `QCltEsseenSharpKernel`, step 11 of 13: `integral_kern`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_kern
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

/-- **`∫ kern T = 1`**, by Fourier inversion of the triangle. -/
theorem integral_kern (hT : 0 < T) : ∫ y, kern T y = 1 := by
  set f : ℝ → ℂ := fun t => (tri T t : ℂ)
  have hF : ∀ w, 𝓕 f w = ((2 * π * kern T (-2 * π * w) : ℝ) : ℂ) := fun w => by
    rw [fourierIntegral_real_eq_integral_exp_smul, ← integral_exp_tri hT]
    refine integral_congr_ae (Filter.Eventually.of_forall fun v => ?_)
    simp only [f, smul_eq_mul]
    push_cast; ring_nf
  have hc : (-2 * π : ℝ) ≠ 0 := by have := Real.pi_pos; linarith
  have hFi : Integrable (𝓕 f) := by
    rw [show 𝓕 f = fun w => ((2 * π * kern T (-2 * π * w) : ℝ) : ℂ) from funext hF]
    exact (((integrable_kern hT).comp_mul_left' hc).const_mul _).ofReal
  have hfi : Integrable f := (integrable_tri hT).ofReal
  have hinv := hfi.fourier_inversion hFi
    (Complex.continuous_ofReal.comp (continuous_tri (T := T))).continuousAt
    (v := 0)
  rw [fourierIntegralInv_eq'] at hinv
  simp only [inner_zero_right, mul_zero, ofReal_zero, zero_mul, Complex.exp_zero, one_smul,
    hF, f, tri_zero, ofReal_one] at hinv
  have e : ∫ v : ℝ, ((2 * π * kern T (-2 * π * v) : ℝ) : ℂ)
      = ((∫ v : ℝ, 2 * π * kern T (-2 * π * v) : ℝ) : ℂ) := integral_ofReal
  rw [e, integral_const_mul, Measure.integral_comp_mul_left (kern T)] at hinv
  have hπ := Real.pi_pos
  rw [abs_inv, abs_of_neg (by linarith : -2 * π < 0), smul_eq_mul] at hinv
  have h := Complex.ofReal_injective (hinv.trans ofReal_one.symm)
  field_simp at h
  linarith

end QOU.Observations.QCltEsseenSharpKernel
