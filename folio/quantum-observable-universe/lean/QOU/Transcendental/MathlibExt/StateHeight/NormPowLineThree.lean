import QOU.Transcendental.MathlibExt.StateHeight.PowKernelThree
import QOU.Transcendental.MathlibExt.StateHeight.NormPowLineNegLe

/-!
# The state integral of 5₂ at ζ = −1/b

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_powLine_three
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Complex.Faddeev in
/-- **The state integral of `5₂` at `ζ = −1/b`** is `O(b^{−3/2})` for real `b → 0`. -/
theorem norm_powLine_three {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1 / 2) :
    ‖powLine 2 1 (23 * b / 48) b (-(b : ℂ)⁻¹)‖ ≤ 16 * (b⁻¹ * √b⁻¹) := by
  have pi := Real.pi_gt_three
  have bi : 0 < b⁻¹ := inv_pos.2 hb
  obtain ⟨X, hX⟩ : ∃ X, X = (Real.exp 1 * b⁻¹ ^ 6) ^ (1 / 12 : ℝ) := ⟨_, rfl⟩
  have X0 : 0 ≤ X := hX ▸ Real.rpow_nonneg (by positivity) _
  have X2 : X ≤ 2 * √b⁻¹ := by
    refine le_of_pow_le_pow_left₀ (n := 12) (by norm_num) (by positivity) ?_
    have e1 : X ^ 12 = Real.exp 1 * b⁻¹ ^ 6 := by
      rw [hX, ← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]; norm_num
    have e2 : √b⁻¹ ^ 12 = b⁻¹ ^ 6 := by
      rw [show (12 : ℕ) = 2 * 6 by rfl, pow_mul, Real.sq_sqrt bi.le]
    rw [e1, mul_pow, e2]
    have := Real.exp_one_lt_d9
    gcongr; norm_num; linarith
  have c : 0 < Real.pi * b / 12 := by positivity
  have v : ∫ y : ℝ, Real.exp (-(Real.pi * b / 12 * |y|)) = 24 / (Real.pi * b) := by
    rw [integral_comp_abs (f := fun x : ℝ => Real.exp (-(Real.pi * b / 12 * x)))]
    have := integral_exp_mul_Ioi (a := -(Real.pi * b / 12)) (by linarith) 0
    simp only [neg_mul, mul_zero, Real.exp_zero] at this
    rw [this]; field_simp; norm_num
  rw [powLine]
  refine (norm_integral_le_of_norm_le ((RamanujanMaster.integrable_exp_neg_mul_abs c).const_mul _)
    (Eventually.of_forall (powKernel_three hb hb1))).trans ?_
  rw [integral_const_mul, v, ← hX]
  calc X * (24 / (Real.pi * b)) ≤ 2 * √b⁻¹ * (24 / (3 * b)) := by gcongr
    _ = _ := by field_simp; norm_num

end Complex.StateHeight
