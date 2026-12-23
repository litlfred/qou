import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `ln q` against `ħ_q = 1 - q⁻¹`, two-sided

For `q > 1` and `b = 1 - q⁻¹`: `b²/3 ≤ ln q / b - 1 - b/2 ≤ q b²/3`.

Archimedean step: T2 log_mul_planckTime_bounds (the logarithm series).
-/

namespace QOU.Transcendental.MassTheory.LogHbarBounds

/-- `b²/3 ≤ ln q · t_P - 1 - b/2 ≤ q b²/3`, where `b = ħ_q = 1 - q⁻¹` and `t_P = 1/b`. -/
theorem log_mul_planckTime_bounds {q b : ℝ} (hq : 1 < q) (hb : b = 1 - q⁻¹) :
    b ^ 2 / 3 ≤ Real.log q * b⁻¹ - 1 - b / 2 ∧ Real.log q * b⁻¹ - 1 - b / 2 ≤ q * b ^ 2 / 3 := by
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ = 1 - b := by rw [hb]; ring
  have hb0 : 0 < b := by rw [hb]; have := inv_lt_one_of_one_lt₀ hq; linarith
  have hb1 : b < 1 := by rw [hb]; have := inv_pos.2 hq0; linarith
  have hL : HasSum (fun n : ℕ => b ^ (n + 1) / ((n : ℝ) + 1)) (Real.log q) := by
    have h := Real.hasSum_pow_div_log_of_abs_lt_one (x := b) (by rwa [abs_of_pos hb0])
    rwa [← hqi, Real.log_inv, neg_neg] at h
  have hT := (hasSum_nat_add_iff' 2).2 hL
  have hG : HasSum (fun n : ℕ => b ^ 3 / 3 * b ^ n) (b ^ 3 / 3 * (1 - b)⁻¹) :=
    (hasSum_geometric_of_lt_one hb0.le hb1).mul_left _
  have hq' : (1 - b)⁻¹ = q := by rw [← hqi, inv_inv]
  rw [hq'] at hG
  norm_num [Finset.sum_range_succ] at hT
  have up := hasSum_le (fun n => by
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    rw [show b ^ 3 / 3 * b ^ n = b ^ (n + 2 + 1) / 3 by ring]
    exact div_le_div_of_nonneg_left (by positivity) (by norm_num) (by linarith)) hT hG
  have lo := hT.summable.sum_le_tsum {0} (fun n _ => by positivity)
  rw [hT.tsum_eq] at lo
  norm_num at lo
  have e : Real.log q * b⁻¹ - 1 - b / 2 = (Real.log q - (b + b ^ 2 / 2)) * b⁻¹ := by field_simp; ring
  rw [e]
  constructor
  · rw [← div_eq_mul_inv, le_div_iff₀ hb0]; nlinarith
  · rw [← div_eq_mul_inv, div_le_iff₀ hb0]; nlinarith

end QOU.Transcendental.MassTheory.LogHbarBounds
