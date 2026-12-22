import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.HabiroNormEqRationalMulZeroModes
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import Mathlib.Tactic
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal

/-!
# `BringSchwingerNormalizationDerivationReal`, step 6 of 9: `habiroNorm_div_general_bringZeroMode`

Split from `QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 habiroNorm_div_general_bringZeroMode
-/


namespace QOU.Archimedean


namespace BringSchwingerNormalizationDerivation

open QOU.QInteger (qIntBal)
open QOU.StandardModel (ewBringZeroMode ewBringZeroMode_eq_one_div_pi
  ewSeifertGenusSum ewSeifertGenusSum_eq_six ewHabiroNorm
  ewFixedPointConst ewDressedTreeComplexity IsElectroweakVevFixedPoint
  ewFixedPointCubic)

section TilingAndSinglePeriod


/-- General `π`-free ratio between `habiroNorm q` and any genus-sum zero-mode
`(2 * G) / bringSurfaceArea` on Bring's surface (`Area(Σ₄) = 12π`):
`habiroNorm q / ((2 * G) / bringSurfaceArea) = 3 * (q + q⁻¹) / (4 * G)`. -/
theorem habiroNorm_div_general_bringZeroMode (q G : ℝ) (hG : G ≠ 0) :
    habiroNorm q / ((2 * G) / bringSurfaceArea) = 3 * (q + q⁻¹) / (4 * G) := by
  unfold habiroNorm bringSurfaceArea bringFundamentalTriangleArea
  have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp
  ring

end TilingAndSinglePeriod


end BringSchwingerNormalizationDerivation
end QOU.Archimedean
