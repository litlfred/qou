import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.Transcendental.Realisation.BoseFromQSymmetric
import QOU.Transcendental.StandardModel.AlphaEmFormCDefectPositivity

/-!
# `FormCTwoLoopIndependence`: `modeSlot_bose`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 modeSlot_bose
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Transcendental.BoseFromQSymmetric
open QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive (deltaB3_pos)

/-- The thermal slot of a line with log-trace weights `c`. -/
noncomputable def modeSlot (c : ℕ → ℤ) (q : ℝ) : ℝ :=
  ∑' n : ℕ, (c (n + 1) : ℝ) * ((1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3)

theorem modeSlot_bose (q : ℝ) : modeSlot (fun _ => 1) q = deltaB3 q := by
  simp [modeSlot, deltaB3]

end QOU.Archimedean.FormCTwoLoopIndependence
