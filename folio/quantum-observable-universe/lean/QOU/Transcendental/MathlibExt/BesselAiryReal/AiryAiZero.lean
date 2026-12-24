import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselSeriesSummable
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryFZero
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryGZero
import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `BesselAiryReal`, step 9 of 9: `airyAi_zero`

Split from `QOU.Transcendental.MathlibExt.BesselAiryReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 airyAi_zero
-/

namespace MathlibExt.BesselAiry
open Real Filter Topology
open scoped Nat

/-- The normalisation check: `Ai(0)` is the constant of DLMF 9.2.3. -/
theorem airyAi_zero : airyAi 0 = airyAiZero := by
  simp [airyAi, airyF_zero, airyG_zero]

end MathlibExt.BesselAiry
