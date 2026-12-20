import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.SummableSixTail

/-!
# `FigureEightVolumeCDT`, step 3 of 5: `summable_L_terms`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_L_terms
-/

namespace QOU.Transcendental.Volumes
open Real

/-! ## `L = T₁ − T₂ + T₄ − T₅` and `T₂ − T₄ = L/4` -/

lemma summable_L_terms :
    Summable (fun n : ℕ => 1 / ((3 * (n : ℝ) + 1) ^ 2) - 1 / ((3 * (n : ℝ) + 2) ^ 2)) := by
  have h1 := summable_inv_affine_sq 3 1 (by norm_num) le_rfl
  have h2 := summable_inv_affine_sq 3 2 (by norm_num) (by norm_num)
  simpa using h1.sub h2
end QOU.Transcendental.Volumes
