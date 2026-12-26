/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.NormWave

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `wave_re`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem wave_re (s : ℝ) : (wave a Ψ s).re = ampl a s * Real.cos (Ψ s) := by
  rw [wave, show -(I * (Ψ s : ℂ)) = ((-Ψ s : ℝ) : ℂ) * I by push_cast; ring, re_ofReal_mul, exp_ofReal_mul_I_re, Real.cos_neg]

end

end QOU.TaylorWoodward.TurningPoint
