import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCCoeffNonneg

/-!
# `FormCTwoLoopIndependence`: `formCPinned_iff_fixedPoint`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 formCPinned_iff_fixedPoint
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

theorem formCPinned_iff_fixedPoint {q α : ℝ} (hq : 1 < q) (hα : 0 < α) :
    FormCPinned q α ↔ FixedPoint q (formCCoeff q) α :=
  ⟨fun h => h.two_loop_self_consistent, fun h => ⟨hq, deltaB3_nonneg hq.le, hα, h⟩⟩

end QOU.Archimedean.FormCTwoLoopIndependence
