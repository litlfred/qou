import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselSeriesSummable
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselJHasSum
import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `BesselAiryReal`, step 5 of 9: `airyF_summable`

Split from `QOU.Transcendental.MathlibExt.BesselAiryReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 airyF_summable
-/

namespace MathlibExt.BesselAiry
open Real Filter Topology
open scoped Nat

theorem airyF_summable (x : ℝ) : Summable (fun k => airyA k * x ^ (3 * k)) := by
  refine Summable.of_norm_bounded (Real.summable_pow_div_factorial (|x| ^ 3)) fun k => ?_
  obtain ⟨h0, h1⟩ := airyA_nonneg_le k
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg h0, abs_pow, pow_mul, div_eq_mul_one_div,
    mul_comm]
  exact mul_le_mul_of_nonneg_left h1 (by positivity)
end MathlibExt.BesselAiry
