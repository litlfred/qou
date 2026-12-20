import QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly
import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PushDataOfPolyBody

/-!
# `PLDeltaPoly`, step 3 of 6: `deltaPushProvider_PL`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deltaPushProvider_PL
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric Module
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section Body
variable [FiniteDimensional ℝ E]

/-- **The prism push is a Δ-move provider with a PL track** (finite dimension). -/
theorem deltaPushProvider_PL (a b c : E) : DeltaPushProvider HasPLTrack a b c := by
  intro wa wb R' hsa hsb hta htb hR' hdisj
  obtain ⟨ι, _, φ, r, hr, ha, hb, hc, hA, hB, hR⟩ := exists_polyBody hsa hsb hta htb hR' hdisj
  exact pushData_of_polyBody φ r hr ha hb hc hA hB hR
end Body
end QOU.MathlibExt.PL
