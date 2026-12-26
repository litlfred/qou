import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FixedPointIffCubic

/-!
# `FormCTwoLoopIndependence`: `formCCoeff_nonneg`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 formCCoeff_nonneg
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

theorem formCCoeff_nonneg {q : ℝ} (hq : 1 < q) : 0 ≤ formCCoeff q :=
  mul_nonneg (habiroNorm_pos (by linarith)).le
    (div_nonneg (deltaB3_nonneg hq.le) (mul_pos Real.pi_pos firstBetti_four_pos).le)

end QOU.Archimedean.FormCTwoLoopIndependence
