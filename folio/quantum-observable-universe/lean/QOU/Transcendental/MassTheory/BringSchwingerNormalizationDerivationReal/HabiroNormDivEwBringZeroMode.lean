import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.HabiroNormDivBringZeroModeValue
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import Mathlib.Tactic
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal

/-!
# `BringSchwingerNormalizationDerivationReal`, step 4 of 9: `habiroNorm_div_ewBringZeroMode`

Split from `QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 habiroNorm_div_ewBringZeroMode
-/


namespace QOU.Archimedean


namespace BringSchwingerNormalizationDerivation

open QOU.QInteger (qIntBal)
open QOU.StandardModel (ewBringZeroMode ewBringZeroMode_eq_one_div_pi
  ewSeifertGenusSum ewSeifertGenusSum_eq_six ewHabiroNorm
  ewFixedPointConst ewDressedTreeComplexity IsElectroweakVevFixedPoint
  ewFixedPointCubic)

section TilingAndSinglePeriod


/-- **Single Transcendental Period Theorem — Electroweak Sector (`π`-Free Ratio)**:
The ratio of the 1-loop normalization `habiroNorm q = (q + q⁻¹) / (8π)` to the electroweak
Bring zero-mode `ewBringZeroMode = 1 / π` is independent of `π` and equals
`(q + q⁻¹) / 8 = (q + q⁻¹) / (2 - bringTilingEuler)`. -/
theorem habiroNorm_div_ewBringZeroMode (q : ℝ) :
    habiroNorm q / ewBringZeroMode = (q + q⁻¹) / 8 ∧
    habiroNorm q / ewBringZeroMode = (q + q⁻¹) / ((2 - bringTilingEuler : ℤ) : ℝ) := by
  have h1 : habiroNorm q / ewBringZeroMode = (q + q⁻¹) / 8 := by
    unfold habiroNorm
    rw [ewBringZeroMode_eq_one_div_pi]
    have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
    field_simp
  refine ⟨h1, ?_⟩
  rw [h1, bringTiling_b1]
  push_cast
  rfl


end TilingAndSinglePeriod
end BringSchwingerNormalizationDerivation
end QOU.Archimedean
