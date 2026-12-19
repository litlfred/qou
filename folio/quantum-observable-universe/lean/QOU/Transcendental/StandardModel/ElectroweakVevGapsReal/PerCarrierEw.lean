import QOU.Transcendental.StandardModel.ElectroweakVevGapsReal.PerCarrierEm

/-!
# `ElectroweakVevGapsReal`, step 2 of 3: `perCarrier_ew`

Split from `QOU.Transcendental.StandardModel.ElectroweakVevGapsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectroweakVevGapsReal.lean`.

Archimedean step: T3 perCarrier_ew (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
-/

namespace QOU.StandardModel.EwVevGaps

open QOU.Archimedean (gaussBonnetArea bringZeroModeValue)
open QOU.StandardModel.EwVevDecomposition
/-- At the three EW carriers on `Σ₄` the per-carrier rule gives `1/π`. -/
theorem perCarrier_ew : perCarrierZeroMode 3 4 = ewBringZeroMode := by
  rw [ewBringZeroMode_eq_one_div_pi]
  unfold perCarrierZeroMode gaussBonnetArea
  have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp
  ring

/-! ## Section 6: reduced decomposition -/

end QOU.StandardModel.EwVevGaps
