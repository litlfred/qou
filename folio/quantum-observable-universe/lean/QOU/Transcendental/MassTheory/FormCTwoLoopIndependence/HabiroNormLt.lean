import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.TreeZeroPos

/-!
# `FormCTwoLoopIndependence`: `habiroNorm_lt`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 habiroNorm_lt
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

theorem habiroNorm_lt {q : ℝ} (hq : 1 < q) : habiroNorm q < treeZero q ^ 2 := by
  have hb := (treeZero_bounds hq).2
  have hi := inv_lt_one_of_one_lt₀ hq
  have hH : habiroNorm q ≤ q + q⁻¹ := by
    unfold habiroNorm
    apply div_le_self (by positivity)
    have := Real.two_le_pi; linarith
  nlinarith

end QOU.Archimedean.FormCTwoLoopIndependence
