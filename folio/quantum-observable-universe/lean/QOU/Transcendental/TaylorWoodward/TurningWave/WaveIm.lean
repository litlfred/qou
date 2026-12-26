/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.WaveRe

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `wave_im`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem wave_im (s : ℝ) : (wave a Ψ s).im = ampl a s * Real.cos (Ψ s + Real.pi / 2) := by
  rw [wave, show -(I * (Ψ s : ℂ)) = ((-Ψ s : ℝ) : ℂ) * I by push_cast; ring, im_ofReal_mul, exp_ofReal_mul_I_im, Real.sin_neg, Real.cos_add_pi_div_two]

end

end QOU.TaylorWoodward.TurningPoint
