import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtRoundCircle
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormDerivRoundCircle

/-!
# The Möbius energy of a rectifiable loop: `isLoop_roundCircle`

Archimedean step: T3 `isLoop_roundCircle`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {c e f : E} {ρ : ℝ} (hρ : 0 < ρ) (he : ‖e‖ = 1) (hf : ‖f‖ = 1) (hef : ⟪e, f⟫ = 0)
include hρ he hf hef

theorem isLoop_roundCircle : IsLoop (2 * Real.pi * ρ) (roundCircle c e f ρ) where
  pos := by positivity
  periodic t := by
    have : (t + 2 * Real.pi * ρ) / ρ = t / ρ + 2 * Real.pi := by field_simp
    rw [roundCircle, this, Real.cos_add_two_pi, Real.sin_add_two_pi, roundCircle]
  lip := lipschitzWith_of_nnnorm_deriv_le (fun t => (hasDerivAt_roundCircle hρ t).differentiableAt) fun t => by
    rw [← NNReal.coe_le_coe, coe_nnnorm, norm_deriv_roundCircle hρ he hf hef]; simp

end MobiusEnergy
