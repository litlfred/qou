import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.LeftEdge

/-!
# The limit of the sum: `sqrt_mul_exp_neg`

A step of `SumLimit`.

Archimedean step: T3 sqrt_mul_exp_neg
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem sqrt_mul_exp_neg {d K : ℝ} (hd : 0 < d) :
    Tendsto (fun N : ℕ => K * (√(N : ℝ) * Real.exp (-(d * N)))) atTop (𝓝 0) := by
  have h1 := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp
      ((tendsto_natCast_atTop_atTop (R := ℝ)).const_mul_atTop hd)
  have h2 := (h1.const_mul d⁻¹)
  rw [mul_zero] at h2
  have h3 : Tendsto (fun N : ℕ => √(N : ℝ) * Real.exp (-(d * N))) atTop (𝓝 0) := by
    refine squeeze_zero' (Eventually.of_forall fun N => by positivity) ?_ h2
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
    simp only [Function.comp, pow_one]
    rw [← mul_assoc, ← mul_assoc, inv_mul_cancel₀ hd.ne', one_mul]
    refine mul_le_mul_of_nonneg_right ?_ (Real.exp_pos _).le
    rw [Real.sqrt_le_left (by positivity)]; nlinarith
  simpa using h3.const_mul K

end MathlibExt.FigureEightGrowth
