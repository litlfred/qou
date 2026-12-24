import QOU.Transcendental.MathlibExt.BesselAiryReal
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryFZero
import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `BesselAiryReal`, step 8 of 9: `airyG_zero`

Split from `QOU.Transcendental.MathlibExt.BesselAiryReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 airyG_zero
-/

namespace MathlibExt.BesselAiry
open Real Filter Topology
open scoped Nat

theorem airyG_zero : airyG 0 = 0 := by
  simp [airyG]
end MathlibExt.BesselAiry
