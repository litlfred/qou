import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import Mathlib.Tactic
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal

/-!
# `BringSchwingerNormalizationDerivationReal`, step 2 of 9: `habiroNorm_tiling_derived`

Split from `QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 habiroNorm_tiling_derived
-/


namespace QOU.Archimedean


namespace BringSchwingerNormalizationDerivation

open QOU.QInteger (qIntBal)
open QOU.StandardModel (ewBringZeroMode ewBringZeroMode_eq_one_div_pi
  ewSeifertGenusSum ewSeifertGenusSum_eq_six ewHabiroNorm
  ewFixedPointConst ewDressedTreeComplexity IsElectroweakVevFixedPoint
  ewFixedPointCubic)

section TilingAndSinglePeriod


/-- **First-Principles Tiling Derivation of the 1-Loop Normalization `H(q)`**:
The denominator `8π` of `habiroNorm q = (q + q⁻¹) / (8π)` is not an independent constant:
it equals `π · (2 - bringTilingEuler)` where `bringTilingEuler = V - E + F = 114 - 360 + 240 = -6`
is the Euler characteristic forced by the `(2,4,5)` hyperbolic triangle tiling of Bring's surface,
and `2 - bringTilingEuler = 8 = b₁(Σ₄)` is the forced first Betti number. -/
theorem habiroNorm_tiling_derived (q : ℝ) :
    habiroNorm q = (q + q⁻¹) / (Real.pi * ((2 - bringTilingEuler : ℤ) : ℝ)) ∧
    habiroNorm q = (q + q⁻¹) / (Real.pi * firstBetti 4) := by
  refine ⟨?_, ?_⟩
  · unfold habiroNorm
    rw [bringTiling_b1]
    push_cast
    ring
  · unfold habiroNorm firstBetti
    ring


end TilingAndSinglePeriod
end BringSchwingerNormalizationDerivation
end QOU.Archimedean
