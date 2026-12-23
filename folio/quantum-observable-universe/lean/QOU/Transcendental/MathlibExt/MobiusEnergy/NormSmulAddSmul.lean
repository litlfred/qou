import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `norm_smul_add_smul`

Archimedean step: T3 `norm_smul_add_smul`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {e f : E}

theorem norm_smul_add_smul (he : ‖e‖ = 1) (hf : ‖f‖ = 1) (hef : ⟪e, f⟫ = 0) (x y : ℝ) :
    ‖x • e + y • f‖ ^ 2 = x ^ 2 + y ^ 2 := by
  rw [norm_add_sq_real, inner_smul_left, inner_smul_right, hef, norm_smul, norm_smul, he, hf]
  simp

end MobiusEnergy
