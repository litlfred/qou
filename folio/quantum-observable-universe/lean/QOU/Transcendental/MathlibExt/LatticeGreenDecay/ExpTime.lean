import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.SymbolPos
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableGreen
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# `exp_time`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 exp_time
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem exp_time {s : ℝ} (hs : 0 < s) : IntegrableOn (fun t => exp (-(t * s))) (Ioi 0) ∧
    ∫ t in Ioi (0 : ℝ), exp (-(t * s)) = s⁻¹ := by
  have e : (fun t : ℝ => exp (-(t * s))) = fun t => exp (-s * t) := by
    funext t; congr 1; ring
  rw [e]
  refine ⟨integrableOn_exp_mul_Ioi (neg_neg_of_pos hs) 0, ?_⟩
  rw [integral_exp_mul_Ioi (neg_neg_of_pos hs) 0]
  simp [neg_div_neg_eq]

end LatticeGreenDecay
