import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.Basic

/-!
# `FigureEightVolumeCDT`, step 1 of 15: `summable_sixTail`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

lemma summable_sixTail (b : ℕ) (hb : 1 ≤ b) :
    Summable (fun m : ℕ => 1 / ((6 * (m : ℝ) + b) ^ 2)) := by
  simpa using summable_inv_affine_sq 6 b (by norm_num) hb

/-! ## `L = T₁ − T₂ + T₄ − T₅` and `T₂ − T₄ = L/4` -/

end QOU.Transcendental.Volumes
