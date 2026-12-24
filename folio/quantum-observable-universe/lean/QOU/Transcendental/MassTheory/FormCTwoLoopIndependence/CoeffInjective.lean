import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ExistsUniqueWindow

/-!
# `FormCTwoLoopIndependence`: `coeff_injective`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 coeff_injective
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

/-- The coupling determines the coefficient. -/
theorem coeff_injective {q c c' α : ℝ} (hα : 0 < α) (h : FixedPoint q c α)
    (h' : FixedPoint q c' α) : c = c' := by
  unfold FixedPoint IsTwoLoopBringFixedPoint at h h'
  have e : (c - c') * α ^ 2 = 0 := by linear_combination h' - h
  rcases mul_eq_zero.mp e with e | e
  · exact sub_eq_zero.mp e
  · exact absurd e (by positivity)

end QOU.Archimedean.FormCTwoLoopIndependence
