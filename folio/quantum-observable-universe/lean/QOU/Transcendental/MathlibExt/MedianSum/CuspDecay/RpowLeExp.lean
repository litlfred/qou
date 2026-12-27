import QOU.Transcendental.MathlibExt.MedianSum.CuspDecay.QCoeffDecay

/-!
# Decay of a cusp form in a cone at a cusp: `rpow_le_exp`

A step of `CuspDecay`.

Archimedean step: T2 rpow_le_exp
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem rpow_le_exp (k : ℝ) {A : ℝ} (hA : 0 < A) : ∃ K : ℝ, 0 ≤ K ∧ ∀ u : ℝ, 1 ≤ u →
    u ^ k ≤ K * Real.exp (A * u) := by
  obtain ⟨n, hn⟩ := exists_nat_ge k
  refine ⟨n.factorial / A ^ n, by positivity, fun u hu => ?_⟩
  have h1 : u ^ k ≤ u ^ n := by
    rw [← Real.rpow_natCast]; exact Real.rpow_le_rpow_of_exponent_le hu hn
  have h2 := Real.pow_div_factorial_le_exp (A * u) (by positivity) n
  have hf : (0 : ℝ) < n.factorial := by exact_mod_cast n.factorial_pos
  refine h1.trans ?_
  rw [div_le_iff₀ hf, mul_pow] at h2
  rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  linarith

end MathlibExt.MedianSum
