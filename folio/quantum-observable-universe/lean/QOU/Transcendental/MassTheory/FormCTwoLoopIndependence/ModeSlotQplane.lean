import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.Transcendental.Realisation.BoseFromQSymmetric
import QOU.Transcendental.StandardModel.AlphaEmFormCDefectPositivity
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeSlotBose

/-!
# `FormCTwoLoopIndependence`: `modeSlot_qplane`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 modeSlot_qplane
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Transcendental.BoseFromQSymmetric
open QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive (deltaB3_pos)

/-- **The quantum plane gives twice the defect**, for any weights that fit its graded ranks. -/
theorem modeSlot_qplane {R : Type*} [CommRing R] [Nontrivial R] (r : R) {c : ℕ → ℤ}
    (h : NewtonLog c (fun k => (QuantumPlane.gradedRank r k : ℤ))) (q : ℝ) :
    modeSlot c q = 2 * deltaB3 q := by
  unfold modeSlot deltaB3
  rw [← tsum_mul_left]
  congr 1; funext n
  rw [qplane_weights_eq_two r h n]; norm_num

end QOU.Archimedean.FormCTwoLoopIndependence
