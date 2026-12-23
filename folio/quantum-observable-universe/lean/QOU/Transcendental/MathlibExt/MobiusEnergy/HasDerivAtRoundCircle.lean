import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `hasDerivAt_roundCircle`

Archimedean step: T3 `hasDerivAt_roundCircle`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {c e f : E} {ρ : ℝ} (hρ : 0 < ρ) (he : ‖e‖ = 1) (hf : ‖f‖ = 1) (hef : ⟪e, f⟫ = 0)
include hρ

theorem hasDerivAt_roundCircle (t : ℝ) :
    HasDerivAt (roundCircle c e f ρ) (-Real.sin (t / ρ) • e + Real.cos (t / ρ) • f) t := by
  have h0 : HasDerivAt (fun t : ℝ => t / ρ) (1 / ρ) t := (hasDerivAt_id t).div_const ρ
  have h1 := ((((Real.hasDerivAt_cos (t / ρ)).comp t h0).const_mul ρ).smul_const e).const_add c
  have h2 := (((Real.hasDerivAt_sin (t / ρ)).comp t h0).const_mul ρ).smul_const f
  refine (h1.add h2).congr_deriv ?_
  congr 2 <;> field_simp

end MobiusEnergy
