/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.AmplPos

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `norm_wave`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem norm_wave {s : ℝ} (h : 0 < gap a s) : ‖wave a Ψ s‖ = ampl a s := by
  rw [wave, norm_mul, norm_real, Real.norm_eq_abs, abs_of_pos (ampl_pos h), show -(I * (Ψ s : ℂ)) = ((-Ψ s : ℝ) : ℂ) * I by push_cast; ring,
    norm_exp_ofReal_mul_I, mul_one]

end

end QOU.TaylorWoodward.TurningPoint
