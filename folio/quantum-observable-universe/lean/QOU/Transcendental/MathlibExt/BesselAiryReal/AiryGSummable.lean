import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselSeriesSummable
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryFSummable
import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `BesselAiryReal`, step 6 of 9: `airyG_summable`

Split from `QOU.Transcendental.MathlibExt.BesselAiryReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 airyG_summable
-/

namespace MathlibExt.BesselAiry
open Real Filter Topology
open scoped Nat

theorem airyG_summable (x : ℝ) : Summable (fun k => airyB k * x ^ (3 * k + 1)) := by
  refine Summable.of_norm_bounded
    ((Real.summable_pow_div_factorial (|x| ^ 3)).mul_left |x|) fun k => ?_
  obtain ⟨h0, h1⟩ := airyB_nonneg_le k
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg h0, abs_pow, pow_succ, pow_mul]
  calc airyB k * ((|x| ^ 3) ^ k * |x|) ≤ 1 / (k ! : ℝ) * ((|x| ^ 3) ^ k * |x|) :=
        mul_le_mul_of_nonneg_right h1 (by positivity)
    _ = |x| * ((|x| ^ 3) ^ k / k !) := by ring
end MathlibExt.BesselAiry
