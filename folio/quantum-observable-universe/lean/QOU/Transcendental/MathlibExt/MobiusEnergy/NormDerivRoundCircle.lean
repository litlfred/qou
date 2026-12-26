import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormSmulAddSmul
import QOU.Transcendental.MathlibExt.MobiusEnergy.HasDerivAtRoundCircle

/-!
# The Möbius energy of a rectifiable loop: `norm_deriv_roundCircle`

Archimedean step: T3 `norm_deriv_roundCircle`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {c e f : E} {ρ : ℝ} (hρ : 0 < ρ) (he : ‖e‖ = 1) (hf : ‖f‖ = 1) (hef : ⟪e, f⟫ = 0)
include hρ he hf hef

theorem norm_deriv_roundCircle (t : ℝ) : ‖deriv (roundCircle c e f ρ) t‖ = 1 := by
  rw [(hasDerivAt_roundCircle hρ t).deriv]
  have := norm_smul_add_smul he hf hef (-Real.sin (t / ρ)) (Real.cos (t / ρ))
  rw [neg_sq, Real.sin_sq_add_cos_sq] at this
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 this

end MobiusEnergy
