import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.TwoLoopCubicWindow
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.DeltaB3Le

/-!
# `FormCTwoLoopIndependence`: `fixedPoint_iff_cubic`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 fixedPoint_iff_cubic
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Core.TwoLoopCubicWindow

/-- Tree term plus zero mode. -/
noncomputable def treeZero (q : ℝ) : ℝ :=
  q * qIntBal q 9 * qIntBal q 10 + (2 * 4) / bringSurfaceArea

/-- The fixed-point equation with the two-loop coefficient `c` left free. -/
def FixedPoint (q c α : ℝ) : Prop :=
  IsTwoLoopBringFixedPoint (q * qIntBal q 9 * qIntBal q 10) 4 q ((hHecke q) ^ 2) c α

/-- The coefficient of the two-loop conjecture. -/
noncomputable def formCCoeff (q : ℝ) : ℝ :=
  habiroNorm q * (deltaB3 q / (Real.pi * firstBetti 4))

theorem fixedPoint_iff_cubic {q c α : ℝ} (hα : α ≠ 0) :
    FixedPoint q c α ↔ cubic (treeZero q) (habiroNorm q) ((hHecke q) ^ 2) c α = 0 := by
  unfold FixedPoint
  rw [twoLoopBringFixedPoint_iff_cubic _ _ _ _ _ α hα]
  rfl

end QOU.Archimedean.FormCTwoLoopIndependence
