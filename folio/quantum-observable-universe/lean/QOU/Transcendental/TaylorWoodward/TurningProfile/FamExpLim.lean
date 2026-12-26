/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile.FamAmplLim

set_option autoImplicit false

/-!
# The profile of the oscillating solution: `Fam.exp_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.exp_lim {Z : ℝ} (hZ : 0 < Z) :
    Tendsto (fun p : ι × ℝ => exp (-(I * Ψ p.1 (pn e t a₁ p.1 p.2)))) (l ×ˢ 𝓝 Z) (𝓝 (exp (-(I * (2 / 3 * Z ^ (3 / 2 : ℝ) : ℝ))))) :=
  (Complex.continuous_exp.tendsto _).comp (((continuous_ofReal.tendsto _).comp (H.phase_lim hZ)).const_mul I).neg

end

end QOU.TaylorWoodward.TurningPoint
