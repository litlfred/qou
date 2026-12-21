import QOU.Transcendental.Information.SingleKnotPressure.SingleKnotPressure
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `SingleKnotPressure`, step 3 of 3: `singleKnot_pressure_indep_weight`

Split from `QOU.Transcendental.Information.SingleKnotPressure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 singleKnot_pressure_indep_weight
-/


namespace QOU.Transcendental.Information


/-- The pressure does not depend on the single-fibre weight `w`, so a photon's excess action
(which only changes `w`) does not change it. -/
theorem singleKnot_pressure_indep_weight {T w₁ w₂ V : ℝ} (hw₁ : 0 < w₁) (hw₂ : 0 < w₂)
    (hV : 0 < V) :
    deriv (fun V => -T * Real.log (V * w₁)) V = deriv (fun V => -T * Real.log (V * w₂)) V := by
  rw [(singleKnot_freeEnergy_hasDerivAt hw₁ hV).deriv, (singleKnot_freeEnergy_hasDerivAt hw₂ hV).deriv]


end QOU.Transcendental.Information
