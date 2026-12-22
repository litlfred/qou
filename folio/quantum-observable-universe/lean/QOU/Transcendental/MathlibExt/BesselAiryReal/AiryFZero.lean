import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselSeriesSummable
import QOU.Transcendental.MathlibExt.BesselAiryReal
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryGSummable
import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `BesselAiryReal`, step 7 of 9: `airyF_zero`

Split from `QOU.Transcendental.MathlibExt.BesselAiryReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 airyF_zero
-/

namespace MathlibExt.BesselAiry
open Real Filter Topology
open scoped Nat

/-- **The Airy function** `Ai(x) = Ai(0) f(x) + Ai'(0) g(x)` (DLMF 9.4.1, Maclaurin form). -/
noncomputable def airyAi (x : ℝ) : ℝ := airyAiZero * airyF x + airyAiPrimeZero * airyG x

theorem airyF_zero : airyF 0 = 1 := by
  rw [airyF, tsum_eq_single 0]
  · simp [airyA]
  · intro k hk
    simp [zero_pow (by omega : 3 * k ≠ 0)]
end MathlibExt.BesselAiry
