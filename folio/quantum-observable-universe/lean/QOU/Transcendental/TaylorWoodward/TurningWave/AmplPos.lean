/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.TurnNear

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `ampl_pos`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

/-- the phase -/
def Phase (e t ρ : ℝ) (a Ψ : ℝ → ℝ) : Prop := ∀ x, t < x → x < ρ → HasDerivAt Ψ (angl a x / e) x

/-- the oscillating solution -/
def wave (a Ψ : ℝ → ℝ) (s : ℝ) : ℂ := ampl a s * exp (-(I * Ψ s))

theorem ampl_pos {s : ℝ} (h : 0 < gap a s) : 0 < ampl a s := Real.rpow_pos_of_pos h _

end

end QOU.TaylorWoodward.TurningPoint
