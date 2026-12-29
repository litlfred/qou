import QOU.Transcendental.MathlibExt.StateHeight.PowKernelNegLe

/-!
# The state integral at ζ = −1/b for real b

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_powLine_neg_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Complex.Faddeev in
/-- **The state integral of `5₂` at `ζ = −1/b` grows at most like a power of `b⁻¹`** for real `b → 0`. -/
theorem norm_powLine_neg_le {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1 / 2) :
    ‖powLine 2 1 (b / 4) b (-(b : ℂ)⁻¹)‖ ≤ 6 * b⁻¹ ^ 7 := by
  have pi := Real.pi_pos
  have c : 0 < Real.pi * b := by positivity
  have v : ∫ y : ℝ, Real.exp (-(Real.pi * b * |y|)) = 2 / (Real.pi * b) := by
    rw [integral_comp_abs (f := fun x : ℝ => Real.exp (-(Real.pi * b * x)))]
    have := integral_exp_mul_Ioi (a := -(Real.pi * b)) (by linarith) 0
    simp only [neg_mul, mul_zero, Real.exp_zero] at this
    rw [this]; field_simp
  rw [powLine]
  refine (norm_integral_le_of_norm_le (((RamanujanMaster.integrable_exp_neg_mul_abs c).const_mul _).const_mul _)
    (Eventually.of_forall (powKernel_neg_le hb hb1))).trans ?_
  rw [integral_const_mul, integral_const_mul, v]
  have e := Real.exp_one_lt_d9.le
  have h : Real.exp 1 * (2 / Real.pi) ≤ 6 := by
    rw [mul_div_assoc', div_le_iff₀ pi]; nlinarith [Real.pi_gt_three]
  calc _ = Real.exp 1 * (2 / Real.pi) * b⁻¹ ^ 7 := by field_simp
    _ ≤ _ := by gcongr

end Complex.StateHeight
