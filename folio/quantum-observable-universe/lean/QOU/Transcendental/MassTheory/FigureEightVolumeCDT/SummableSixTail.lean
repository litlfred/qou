import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.SummableInvAffineSq

/-!
# `FigureEightVolumeCDT`, step 2 of 5: `summable_sixTail`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_sixTail
-/

namespace QOU.Transcendental.Volumes
open Real

lemma summable_sixTail (b : ℕ) (hb : 1 ≤ b) :
    Summable (fun m : ℕ => 1 / ((6 * (m : ℝ) + b) ^ 2)) := by
  simpa using summable_inv_affine_sq 6 b (by norm_num) hb
end QOU.Transcendental.Volumes
