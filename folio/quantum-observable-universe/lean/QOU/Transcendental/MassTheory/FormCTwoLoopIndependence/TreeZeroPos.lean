import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.TreeZeroBounds

/-!
# `FormCTwoLoopIndependence`: `treeZero_pos`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 treeZero_pos
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

theorem treeZero_pos {q : ℝ} (hq : 1 < q) : 0 < treeZero q := by
  have := (treeZero_bounds hq).2; linarith

end QOU.Archimedean.FormCTwoLoopIndependence
