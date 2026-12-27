import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.HabiroNormLt

/-!
# `FormCTwoLoopIndependence`: `cubic_end_pos`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 cubic_end_pos
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

/-- The cubic is positive at the end of the window. -/
theorem cubic_end_pos {q c : ℝ} (hq : 1 < q) (hc : 0 ≤ c) :
    0 < cubic (treeZero q) (habiroNorm q) ((hHecke q) ^ 2) c (1 / treeZero q) := by
  have hT := treeZero_pos hq
  have hH := habiroNorm_pos (show 0 < q by linarith)
  have hk : (hHecke q) ^ 2 * (1 / treeZero q) < 1 := by
    rw [mul_one_div, div_lt_one hT]; have := (treeZero_bounds hq).1; linarith
  have e : cubic (treeZero q) (habiroNorm q) ((hHecke q) ^ 2) c (1 / treeZero q) =
      c * (1 / treeZero q) ^ 3 +
        habiroNorm q * (1 / treeZero q) ^ 2 * (1 - (hHecke q) ^ 2 * (1 / treeZero q)) +
        (treeZero q * (1 / treeZero q) - 1) := by unfold cubic; ring
  rw [e, mul_one_div_cancel hT.ne', sub_self, add_zero]
  have h1 : 0 < 1 / treeZero q := by positivity
  have h2 : 0 < 1 - (hHecke q) ^ 2 * (1 / treeZero q) := by linarith
  positivity

end QOU.Archimedean.FormCTwoLoopIndependence
