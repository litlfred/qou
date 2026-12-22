import QOU.StandardModel.ElectroweakVevGaps
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal
import QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal.EwVevUniqueInWindow

/-!
# `ElectroweakVevGapsReal`, step 1 of 3: `perCarrier_em`

Split from `QOU.Transcendental.StandardModel.ElectroweakVevGapsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectroweakVevGapsReal.lean`.

Archimedean step: T3 perCarrier_em (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
-/

namespace QOU.StandardModel.EwVevGaps

open QOU.Archimedean (gaussBonnetArea bringZeroModeValue)
open QOU.StandardModel.EwVevDecomposition
  (EwVevHypotheses carrierRuleZeroMode carrierRule_ew)

/-- Per-carrier rule on `ℝ` (`p = Real.pi`): `Z = n · g / Area(Σ_g)`. -/
noncomputable def perCarrierZeroMode (n g : ℝ) : ℝ := n * g / gaussBonnetArea g

/-- At the two EM carriers on `Σ₄` the per-carrier rule gives `2/(3π)`. -/
theorem perCarrier_em : perCarrierZeroMode 2 4 = bringZeroModeValue := by
  unfold perCarrierZeroMode gaussBonnetArea bringZeroModeValue
  have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp
  ring

end QOU.StandardModel.EwVevGaps
