import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Powers against exponentials

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 rpow_le_exp
-/

set_option autoImplicit false

namespace MellinGrowth

open Set

/-- `t^σ ≤ exp(c t) exp(σ²/c)` for `t, c > 0` and `σ ≥ 0`: the logarithm is at most `2√t`. -/
theorem rpow_le_exp {c t σ : ℝ} (hc : 0 < c) (ht : 0 < t) (hσ : 0 ≤ σ) :
    t ^ σ ≤ Real.exp (c * t) * Real.exp (σ ^ 2 / c) := by
  have hs : 0 < √t := Real.sqrt_pos.mpr ht
  have h1 : Real.log t ≤ 2 * √t := by
    have := Real.log_le_self hs.le
    rw [Real.log_sqrt ht.le] at this
    linarith
  have h2 : 2 * σ * √t ≤ c * t + σ ^ 2 / c := by
    have h3 : c * t + σ ^ 2 / c - 2 * σ * √t = (c * √t - σ) ^ 2 / c := by
      field_simp
      ring_nf
      rw [Real.sq_sqrt ht.le]
    have : 0 ≤ (c * √t - σ) ^ 2 / c := by positivity
    linarith
  rw [Real.rpow_def_of_pos ht, ← Real.exp_add]
  refine Real.exp_le_exp.mpr ?_
  nlinarith

end MellinGrowth
