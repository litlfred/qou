import QOU.Transcendental.MathlibExt.BorelLaplace.IntegrableOnBorelIntegrand
import QOU.Transcendental.MathlibExt.BorelResummation
import QOU.Transcendental.MathlibExt.BorelResummation.AbsBorelTransformValueLeOfGevrey1
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `BorelLaplace`, step 4 of 7: `integral_norm_borelIntegrand`

Split from `QOU.Transcendental.MathlibExt.BorelLaplace` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_norm_borelIntegrand
-/

namespace Borel
open scoped Nat
open MeasureTheory Set
open scoped ENNReal

/-- `∫₀^∞ ‖e^{−t}(borelCoeff a n)(z t)ⁿ‖ dt = |aₙ| |z|ⁿ`. The `|borelCoeff a n|`
    and the `n!` from `laplace_pow_eq_factorial` cancel to `|aₙ|`. -/
theorem integral_norm_borelIntegrand (a : ℕ → ℝ) (z : ℝ) (n : ℕ) :
    ∫ t in Ioi (0 : ℝ), ‖Real.exp (-t) * (borelCoeff a n * (z * t) ^ n)‖
      = |a n| * |z| ^ n := by
  have key : EqOn (fun t => ‖Real.exp (-t) * (borelCoeff a n * (z * t) ^ n)‖)
      (fun t => (|borelCoeff a n| * |z| ^ n) * (Real.exp (-t) * t ^ n)) (Ioi 0) := by
    intro t ht
    have h1 : |Real.exp (-t)| = Real.exp (-t) := abs_of_pos (Real.exp_pos _)
    have h2 : |t| = t := abs_of_pos ht
    simp only [Real.norm_eq_abs]
    rw [abs_mul, h1, abs_mul, abs_pow, abs_mul, h2, mul_pow]
    ring
  rw [setIntegral_congr_fun measurableSet_Ioi key, integral_const_mul,
    laplace_pow_eq_factorial]
  unfold borelCoeff
  rw [abs_div, abs_of_pos (show (0 : ℝ) < (n ! : ℝ) by positivity)]
  field_simp
end Borel
