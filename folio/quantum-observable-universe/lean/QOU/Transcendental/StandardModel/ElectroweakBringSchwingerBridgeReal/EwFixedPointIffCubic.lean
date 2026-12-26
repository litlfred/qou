import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal.EwBringZeroModeEqThreeHalvesBringZeroMode

/-!
# `ElectroweakBringSchwingerBridgeReal`, step 3 of 4: `ewFixedPoint_iff_cubic`

Split from `QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectroweakBringSchwingerBridgeReal.lean`.

Archimedean step: T3 ewFixedPoint_iff_cubic (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
-/

set_option autoImplicit false
namespace QOU.StandardModel

open QOU.Archimedean (bringZeroModeValue gaussBonnetArea bringSurfaceArea
  bringSurfaceArea_eq_gaussBonnet)
open QOU.QInteger (qIntBal)

/-- Constant part `T_EW(q) = ewDressedTreeComplexity q + ewBringZeroMode` on `ℝ`. -/
noncomputable def ewFixedPointConst (q : ℝ) : ℝ :=
  ewDressedTreeComplexity q + ewBringZeroMode

/-- Shared Bring harmonic-1-form normalization `H = [2]_q / (8π)` on `ℝ`. -/
noncomputable def ewHabiroNorm (q : ℝ) : ℝ :=
  qIntBal q 2 / (8 * Real.pi)

/-- Electroweak self-consistency relation on `ℝ` (`p = Real.pi`). -/
def IsElectroweakVevFixedPoint (q α_v : ℝ) : Prop :=
  1 / α_v = ewFixedPointConst q + ewLoopSign * (α_v * ewHabiroNorm q * (1 - ewLoopContraction q * α_v))

/-- Characteristic electroweak cubic on `ℝ` (`p = Real.pi`). -/
noncomputable def ewFixedPointCubic (q α_v : ℝ) : ℝ :=
  -(ewLoopSign * (ewLoopContraction q * ewHabiroNorm q)) * α_v ^ 3
    + ewLoopSign * ewHabiroNorm q * α_v ^ 2 + ewFixedPointConst q * α_v - 1

/-- The `ℝ` objects are the symbolic ones at `p = π` (which read `1 / x` as `Ring.inverse x`,
that is `x⁻¹` on `ℝ`), so the equivalence is `ewFixedPoint_iff_cubicP` at `p = π`. -/
theorem ewFixedPoint_iff_cubic (q α_v : ℝ) (hα : α_v ≠ 0) :
    IsElectroweakVevFixedPoint q α_v ↔ ewFixedPointCubic q α_v = 0 := by
  have hh : ewHabiroNorm q = ewHabiroNormP Real.pi q := by
    unfold ewHabiroNorm ewHabiroNormP
    rw [Ring.inverse_eq_inv', div_eq_mul_inv]
  have hc : ewFixedPointConst q = ewFixedPointConstP Real.pi q := by
    unfold ewFixedPointConst ewFixedPointConstP
    rw [ewBringZeroMode_eq_one_div_pi, (show ewBringZeroModeP Real.pi = 1 / Real.pi by rw [ewBringZeroModeP_eq_inverse _ (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr three_ne_zero), Ring.inverse_eq_inv', one_div])]
  have h := ewFixedPoint_iff_cubicP Real.pi q α_v (isUnit_iff_ne_zero.mpr hα)
  unfold IsElectroweakVevFixedPointP ewFixedPointCubicP at h
  unfold IsElectroweakVevFixedPoint ewFixedPointCubic
  rw [hc, hh, one_div, ← Ring.inverse_eq_inv']
  exact h

end QOU.StandardModel
