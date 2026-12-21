import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.HabiroNormDivEwBringZeroMode
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import Mathlib.Tactic
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal

/-!
# `BringSchwingerNormalizationDerivationReal`, step 5 of 9: `habiroNorm_eq_rational_mul_zeroModes`

Split from `QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 habiroNorm_eq_rational_mul_zeroModes
-/


namespace QOU.Archimedean


namespace BringSchwingerNormalizationDerivation

open QOU.QInteger (qIntBal)
open QOU.StandardModel (ewBringZeroMode ewBringZeroMode_eq_one_div_pi
  ewSeifertGenusSum ewSeifertGenusSum_eq_six ewHabiroNorm
  ewFixedPointConst ewDressedTreeComplexity IsElectroweakVevFixedPoint
  ewFixedPointCubic)

section TilingAndSinglePeriod


/-- Exact reconstruction of `habiroNorm q` as a `π`-free `q`-rational multiple of the
tiling-derived zero-modes `bringZeroModeValue` and `ewBringZeroMode`. -/
theorem habiroNorm_eq_rational_mul_zeroModes (q : ℝ) :
    habiroNorm q = (3 * (q + q⁻¹) / 16) * bringZeroModeValue ∧
    habiroNorm q = ((q + q⁻¹) / 8) * ewBringZeroMode := by
  have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
  refine ⟨?_, ?_⟩
  · unfold habiroNorm bringZeroModeValue
    field_simp
    ring
  · unfold habiroNorm
    rw [ewBringZeroMode_eq_one_div_pi]
    field_simp


end TilingAndSinglePeriod
end BringSchwingerNormalizationDerivation
end QOU.Archimedean
