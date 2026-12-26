/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile.FamExpLim

set_option autoImplicit false

/-!
# The profile of the oscillating solution: `Fam.ws_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.ws_lim {Z : ℝ} (hZ : 0 < Z) : Tendsto (fun p : ι × ℝ => ws e t a a₁ Ψ p.1 p.2) (l ×ˢ 𝓝 Z) (𝓝 (prof Z)) := by
  refine (((continuous_ofReal.tendsto _).comp (H.ampl_lim hZ)).mul (H.exp_lim hZ)).congr fun p => ?_
  simp only [ws, wave, Function.comp_apply, ofReal_mul]; ring

end

end QOU.TaylorWoodward.TurningPoint
