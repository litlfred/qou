import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal.EwBringZeroModeEqOneDivPi

/-!
# `ElectroweakBringSchwingerBridgeReal`, step 2 of 4: `ewBringZeroMode_eq_three_halves_bringZeroMode`

Split from `QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectroweakBringSchwingerBridgeReal.lean`.

Archimedean step: T3 ewBringZeroMode_eq_three_halves_bringZeroMode (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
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
  have h := ewBringZeroModeP_eq_three_halves_bringZeroModeP (K := ℝ) Real.pi
    (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr three_ne_zero)
    (isUnit_iff_ne_zero.mpr (by norm_num : (5 : ℝ) ≠ 0))
  rw [e] at h
  unfold QOU.Archimedean.bringSurfaceAreaP QOU.Archimedean.bringFundamentalTriangleAreaP
    QOU.Archimedean.bringZeroModeValueP at h
  unfold QOU.Archimedean.bringSurfaceArea QOU.Archimedean.bringFundamentalTriangleArea
    QOU.Archimedean.bringZeroModeValue
  simp only [Ring.inverse_eq_inv', div_eq_mul_inv] at h ⊢
  exact h

end QOU.StandardModel
