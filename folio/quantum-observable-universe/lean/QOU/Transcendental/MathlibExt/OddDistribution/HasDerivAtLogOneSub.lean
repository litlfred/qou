import QOU.Transcendental.MathlibExt.OddDistribution.OneSubMemSlitPlane
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# The derivative of `log(1 - c e^{-t})`

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 hasDerivAt_log_one_sub
-/

set_option autoImplicit false
open Finset Complex Filter Topology

namespace OddDistribution

/-- The derivative of `log(1 - c e^{-t})`. -/
theorem hasDerivAt_log_one_sub {c : ℂ} (hc : ‖c‖ = 1) (hc1 : c ≠ 1) {t : ℝ} (ht : 0 ≤ t) :
    HasDerivAt (fun t : ℝ => log (1 - c * (Real.exp (-t) : ℝ)))
      (c * (Real.exp (-t) : ℝ) / (1 - c * (Real.exp (-t) : ℝ))) t := by
  have h1 : HasDerivAt (fun t : ℝ => ((Real.exp (-t) : ℝ) : ℂ)) (-(Real.exp (-t) : ℝ) : ℂ) t := by
    have := ((Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)).ofReal_comp
    simpa using this
  have h2 := (h1.const_mul c).const_sub 1
  refine (h2.clog_real (one_sub_mem_slitPlane hc hc1 (Real.exp_pos _).le
    (Real.exp_le_one_iff.mpr (by linarith)))).congr_deriv ?_
  ring

end OddDistribution
