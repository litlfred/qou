import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveEnergyEqFourIff
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveLoopEnergyEq
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormDerivRoundCircle
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveRoundCircle
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsRoundCircleRangeRoundCircle

/-!
# The Möbius energy of a rectifiable loop: `loopEnergy_roundCircle`

Archimedean step: T3 `loopEnergy_roundCircle`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {c e f : E} {ρ : ℝ} (hρ : 0 < ρ) (he : ‖e‖ = 1) (hf : ‖f‖ = 1) (hef : ⟪e, f⟫ = 0)
include hρ he hf hef

/-- **A round circle has energy `4`.** -/
theorem loopEnergy_roundCircle : loopEnergy (2 * Real.pi * ρ) (roundCircle c e f ρ) = 4 := by
  have h := isClosedCurve_roundCircle (c := c) hρ he hf hef
  rw [h.loopEnergy_eq (norm_deriv_roundCircle hρ he hf hef),
    h.energy_eq_four_iff.2 (isRoundCircle_range_roundCircle hρ he hf hef)]
  simp

end MobiusEnergy
