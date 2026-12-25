/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.TurnWaveResidual

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `wr_wave`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem wr_wave (s x : ℝ) : wr (conj (wave a Ψ s)) (conj (wave a Ψ x)) (wave a Ψ s) (wave a Ψ x) =
    2 * I * (ampl a s * ampl a x * Real.sin (Ψ x - Ψ s) : ℝ) := by
  have k : ∀ y : ℝ, conj (exp (-(I * y))) = exp (I * y) := fun y => by rw [← exp_conj]; simp
  simp only [wr, MathlibExt.discreteWronskian, wave, map_mul, conj_ofReal, k]
  rw [ofReal_mul, ofReal_mul, ofReal_sin, Complex.sin, ofReal_sub]
  have e1 : exp (I * Ψ x) * exp (-(I * Ψ s)) = exp ((Ψ x - Ψ s) * I) := by rw [← exp_add]; ring_nf
  have e2 : exp (I * Ψ s) * exp (-(I * Ψ x)) = exp (-(Ψ x - Ψ s) * I) := by rw [← exp_add]; ring_nf
  linear_combination (ampl a s * ampl a x : ℂ) * (e1 - e2) + (ampl a s * ampl a x : ℂ) * (exp ((Ψ x - Ψ s) * I) - exp (-(Ψ x - Ψ s) * I)) * I_sq

end

end QOU.TaylorWoodward.TurningPoint
