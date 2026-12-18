import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal

/-!
# `ElectroweakBringSchwingerBridgeReal`, step 1 of 4: `ewBringZeroMode_eq_one_div_pi`

Split from `QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectroweakBringSchwingerBridgeReal.lean`.

Archimedean step: T3 ewBringZeroMode_eq_one_div_pi (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
-/

set_option autoImplicit false
namespace QOU.StandardModel

open QOU.Archimedean (bringZeroModeValue gaussBonnetArea bringSurfaceArea
  bringSurfaceArea_eq_gaussBonnet)
open QOU.QInteger (qIntBal)

/-- Archimedean electroweak Bring zero-mode `2 · G_EW / Area(Σ₄)` on `ℝ`. -/
noncomputable def ewBringZeroMode : ℝ :=
  (2 * (ewSeifertGenusSum : ℝ)) / gaussBonnetArea 4

theorem ewBringZeroMode_eq_one_div_pi :
    ewBringZeroMode = 1 / Real.pi := by
  have e : ewBringZeroModeP Real.pi = ewBringZeroMode := by
    unfold ewBringZeroModeP ewBringZeroMode
    rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]
    rfl
  rw [← e]
  exact (show ewBringZeroModeP Real.pi = 1 / Real.pi by rw [ewBringZeroModeP_eq_inverse _ (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr three_ne_zero), Ring.inverse_eq_inv', one_div])

end QOU.StandardModel
