import Mathlib.Analysis.MeanInequalities
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# `FormCTwoLoopIndependence`: `one_sub_le_deltaB3`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 one_sub_le_deltaB3
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent

theorem one_sub_le_deltaB3 {q : ℝ} (hq : 1 ≤ q) : 1 - (q ^ 2)⁻¹ ≤ deltaB3 q := by
  have h := (deltaB3_summable hq).sum_le_tsum (Finset.range 1)
    (fun n _ => deltaB3_term_nonneg hq n)
  simpa [deltaB3] using h

end QOU.Archimedean.FormCTwoLoopIndependence
