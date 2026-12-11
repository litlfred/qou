import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal

/-!
# `ElectroweakBringSchwingerBridgeReal`, step 1 of 4: `ewBringZeroMode_eq_one_div_pi`

Split from `QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectroweakBringSchwingerBridgeReal.lean`.

Archimedean step: T1 ewBringZeroMode_eq_one_div_pi
-/

set_option autoImplicit false
namespace QOU.StandardModel

open QOU.Archimedean (bringZeroModeValue gaussBonnetArea bringSurfaceArea
  bringSurfaceArea_eq_gaussBonnet)
open QOU.QInteger (qIntBal)

/-- Archimedean electroweak Bring zero-mode `2 · G_EW / Area(Σ₄)` on `ℝ`. -/
noncomputable def ewBringZeroMode : ℝ :=
  (2 * (ewSeifertGenusSum : ℝ)) / gaussBonnetArea 4

/-- The symbolic zero-mode at `p = π` is the archimedean one. -/
theorem ewBringZeroModeP_pi : ewBringZeroModeP Real.pi = ewBringZeroMode := by
  unfold ewBringZeroModeP ewBringZeroMode
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  rfl

theorem ewBringZeroMode_eq_one_div_pi :
    ewBringZeroMode = 1 / Real.pi := by
  rw [← ewBringZeroModeP_pi]
  exact ewBringZeroModeP_eq_one_div_p Real.pi_ne_zero

end QOU.StandardModel
