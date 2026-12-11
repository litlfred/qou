import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal.EwBringZeroModeEqOneDivPi

/-!
# `ElectroweakBringSchwingerBridgeReal`, step 2 of 4: `ewBringZeroMode_eq_three_halves_bringZeroMode`

Split from `QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectroweakBringSchwingerBridgeReal.lean`.

Archimedean step: T1 ewBringZeroMode_eq_three_halves_bringZeroMode
-/

set_option autoImplicit false
namespace QOU.StandardModel

open QOU.Archimedean (bringZeroModeValue gaussBonnetArea bringSurfaceArea
  bringSurfaceArea_eq_gaussBonnet)
open QOU.QInteger (qIntBal)

theorem ewBringZeroMode_eq_three_halves_bringZeroMode :
    (2 * (ewSeifertGenusSum : ℝ)) / bringSurfaceArea = ewBringZeroMode ∧
    ewBringZeroMode = (3 / 2 : ℝ) * bringZeroModeValue := by
  have e : ewBringZeroModeP Real.pi = ewBringZeroMode := by
    unfold ewBringZeroModeP ewBringZeroMode
    rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]
    rfl
  rw [← e]
  exact ewBringZeroModeP_eq_three_halves_bringZeroModeP Real.pi_ne_zero

end QOU.StandardModel
