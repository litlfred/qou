import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The change of the argument along a path that closes up to sign

Archimedean step: T3 exists_integral_im_logDeriv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory

/-- **The change of the argument is a multiple of `π`** if the path closes up to sign. -/
theorem exists_integral_im_logDeriv {b b' : ℝ → ℂ} (hb : ∀ x, HasDerivAt b (b' x) x) (hc : Continuous b') (h0 : ∀ x, b x ≠ 0)
    (h1 : b 1 = b 0 ∨ b 1 = -b 0) : ∃ m : ℤ, ∫ x in (0 : ℝ)..1, (b' x / b x).im = m * Real.pi := by
  have hbc : Continuous b := continuous_iff_continuousAt.2 fun x => (hb x).continuousAt
  have hqc : Continuous fun x => b' x / b x := hc.div hbc h0
  let E : ℝ → ℂ := fun x => ∫ t in (0 : ℝ)..x, b' t / b t
  have hE : ∀ x, HasDerivAt E (b' x / b x) x := fun x => intervalIntegral.integral_hasDerivAt_right (hqc.intervalIntegrable _ _)
    hqc.aestronglyMeasurable.stronglyMeasurableAtFilter hqc.continuousAt
  have h2 : ∀ x, HasDerivAt (fun x => b x * Complex.exp (-E x)) 0 x := fun x => by
    refine ((hb x).mul (hE x).neg.cexp).congr_deriv ?_
    have := h0 x
    field_simp
    ring
  have h3 := is_const_of_deriv_eq_zero (fun x => (h2 x).differentiableAt) (fun x => (h2 x).deriv) 1 0
  have hE0 : E 0 = 0 := intervalIntegral.integral_same
  simp only [hE0, neg_zero, Complex.exp_zero, mul_one] at h3
  have h4 : b 1 = b 0 * Complex.exp (E 1) := by rw [← h3, mul_assoc, ← Complex.exp_add]; simp
  have h5 : Complex.exp (2 * E 1) = 1 := by
    have h6 : Complex.exp (E 1) = 1 ∨ Complex.exp (E 1) = -1 := by
      rcases h1 with h | h <;> rw [h] at h4
      · exact .inl (mul_left_cancel₀ (h0 0) (by rw [← h4, mul_one]))
      · exact .inr (mul_left_cancel₀ (h0 0) (by rw [← h4]; ring))
    rw [two_mul, Complex.exp_add]
    rcases h6 with h | h <;> rw [h] <;> norm_num
  obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.1 h5
  refine ⟨m, ?_⟩
  have h7 : ∫ x in (0 : ℝ)..1, (b' x / b x).im = (E 1).im :=
    Complex.imCLM.intervalIntegral_comp_comm (hqc.intervalIntegrable _ _)
  rw [h7]
  have h8 : E 1 = m * Real.pi * Complex.I := by linear_combination hm / 2
  rw [h8]; simp

end QOU.HyperbolicVolume.Neumann
