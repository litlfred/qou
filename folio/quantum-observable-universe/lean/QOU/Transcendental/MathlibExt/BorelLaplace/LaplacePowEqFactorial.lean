import QOU.Transcendental.MathlibExt.BorelResummation
import QOU.Transcendental.MathlibExt.BorelResummation.AbsBorelTransformValueLeOfGevrey1
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `BorelLaplace`, step 1 of 7: `laplace_pow_eq_factorial`

Split from `QOU.Transcendental.MathlibExt.BorelLaplace` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 laplace_pow_eq_factorial
-/

namespace Borel

open scoped Nat
open MeasureTheory Set

/-- **The Laplace term-wise engine**: `∫₀^∞ e^{−t} tⁿ dt = n!`. Euler's Gamma
    integral at the natural argument `s = n + 1`, with `Real.rpow` collapsed to
    the monoid power on `t`. This is the single analytic fact underneath Borel
    resummation — every `n!` that Borel division removed is restored by this
    Laplace integral. -/
theorem laplace_pow_eq_factorial (n : ℕ) :
    ∫ t in Ioi (0 : ℝ), Real.exp (-t) * t ^ n = (n ! : ℝ) := by
  have hs : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have h := Real.Gamma_eq_integral hs
  rw [Real.Gamma_nat_eq_factorial] at h
  rw [h]
  refine setIntegral_congr_fun measurableSet_Ioi (fun x _ => ?_)
  rw [add_sub_cancel_right, Real.rpow_natCast]
end Borel
