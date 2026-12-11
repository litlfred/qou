import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal.EwBringZeroModeEqThreeHalvesBringZeroMode

/-!
# `ElectroweakBringSchwingerBridgeReal`, step 3 of 4: `ewFixedPoint_iff_cubic`

Split from `QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectroweakBringSchwingerBridgeReal.lean`.

Archimedean step: T1 ewFixedPoint_iff_cubic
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
  1 / α_v = ewFixedPointConst q - α_v * ewHabiroNorm q * (1 - (hbarQ q) ^ 2 * α_v)

/-- Characteristic electroweak cubic on `ℝ` (`p = Real.pi`). -/
noncomputable def ewFixedPointCubic (q α_v : ℝ) : ℝ :=
  (hbarQ q) ^ 2 * ewHabiroNorm q * α_v ^ 3 - ewHabiroNorm q * α_v ^ 2
    + ewFixedPointConst q * α_v - 1

/-! The `ℝ` objects are the symbolic ones at `p = π` (the symbolic ones read `1 / x` as
`Ring.inverse x`, which is `x⁻¹` on `ℝ`). -/

theorem ewHabiroNorm_eq_P (q : ℝ) : ewHabiroNorm q = ewHabiroNormP Real.pi q := by
  unfold ewHabiroNorm ewHabiroNormP
  rw [Ring.inverse_eq_inv', div_eq_mul_inv]

theorem ewFixedPointConst_eq_P (q : ℝ) : ewFixedPointConst q = ewFixedPointConstP Real.pi q := by
  unfold ewFixedPointConst ewFixedPointConstP
  rw [ewBringZeroModeP_pi]

theorem ewFixedPointCubic_eq_P (q α_v : ℝ) :
    ewFixedPointCubic q α_v = ewFixedPointCubicP Real.pi q α_v := by
  unfold ewFixedPointCubic ewFixedPointCubicP
  rw [ewFixedPointConst_eq_P, ewHabiroNorm_eq_P]

theorem isElectroweakVevFixedPoint_iff_P (q α_v : ℝ) :
    IsElectroweakVevFixedPoint q α_v ↔ IsElectroweakVevFixedPointP Real.pi q α_v := by
  unfold IsElectroweakVevFixedPoint IsElectroweakVevFixedPointP
  rw [ewFixedPointConst_eq_P, ewHabiroNorm_eq_P, one_div, Ring.inverse_eq_inv']

theorem ewFixedPoint_iff_cubic (q α_v : ℝ) (hα : α_v ≠ 0) :
    IsElectroweakVevFixedPoint q α_v ↔ ewFixedPointCubic q α_v = 0 := by
  rw [isElectroweakVevFixedPoint_iff_P, ewFixedPointCubic_eq_P]
  exact ewFixedPoint_iff_cubicP Real.pi q α_v (isUnit_iff_ne_zero.mpr hα)

end QOU.StandardModel
