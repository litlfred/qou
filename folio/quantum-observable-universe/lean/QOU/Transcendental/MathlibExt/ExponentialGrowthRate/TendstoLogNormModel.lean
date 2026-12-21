import QOU.Transcendental.MathlibExt.ExponentialGrowthRate.TendstoConstDivNatCastAtTop
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Topology.Algebra.Order.Field

/-!
# `ExponentialGrowthRate`, step 3 of 7: `tendsto_log_norm_model`

Split from `QOU.Transcendental.MathlibExt.ExponentialGrowthRate` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_log_norm_model
-/

namespace MathlibExt
open Filter Topology

/-- **The model's growth rate is `Re ζ`.**

`‖e^{Nζ}·N^p·ω‖ = e^{N·Re ζ}·N^p·‖ω‖`, so its log over `N` is
`Re ζ + p·(log N)/N + log‖ω‖/N`, and both correction terms vanish. The exponent `p` is
arbitrary — `3/2` for Ohtsuki's `5₂`, `1/2` for the deformed torus-knot expansions —
and never enters the limit. -/
theorem tendsto_log_norm_model (ζ ω : ℂ) (hω : ω ≠ 0) (p : ℝ) :
    Tendsto
      (fun N : ℕ =>
        Real.log ‖Complex.exp ((N : ℂ) * ζ) * (((N : ℝ) ^ p : ℝ) : ℂ) * ω‖ / (N : ℝ))
      atTop (𝓝 ζ.re) := by
  have heq : ∀ᶠ N : ℕ in atTop,
      Real.log ‖Complex.exp ((N : ℂ) * ζ) * (((N : ℝ) ^ p : ℝ) : ℂ) * ω‖ / (N : ℝ)
        = ζ.re + (p * Real.log (N : ℝ) + Real.log ‖ω‖) / (N : ℝ) := by
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
    have h1 : ‖Complex.exp ((N : ℂ) * ζ)‖ = Real.exp ((N : ℝ) * ζ.re) := by
      rw [Complex.norm_exp]
      congr 1
      simp [Complex.mul_re]
    have h2 : ‖((((N : ℝ)) ^ p : ℝ) : ℂ)‖ = (N : ℝ) ^ p := by
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.rpow_pos_of_pos hNpos p)]
    rw [norm_mul, norm_mul, h1, h2,
      Real.log_mul (by positivity) (norm_ne_zero_iff.mpr hω),
      Real.log_mul (Real.exp_ne_zero _) (by positivity),
      Real.log_exp, Real.log_rpow hNpos]
    field_simp
    ring
  -- `heq` is an `Eventually` of an equation; `.symm` needs it seen as `EventuallyEq`,
  -- which is the same proposition but not the same head symbol for dot notation.
  refine Tendsto.congr' (Filter.EventuallyEq.symm heq) ?_
  have hcorr : Tendsto
      (fun N : ℕ => (p * Real.log (N : ℝ) + Real.log ‖ω‖) / (N : ℝ)) atTop (𝓝 0) := by
    have hsplit : ∀ N : ℕ, (p * Real.log (N : ℝ) + Real.log ‖ω‖) / (N : ℝ)
        = p * (Real.log (N : ℝ) / (N : ℝ)) + Real.log ‖ω‖ / (N : ℝ) := by
      intro N; ring
    simp only [hsplit]
    simpa using
      ((tendsto_log_natCast_div_atTop.const_mul p).add
        (tendsto_const_div_natCast_atTop (Real.log ‖ω‖)))
  simpa using tendsto_const_nhds.add hcorr
end MathlibExt
