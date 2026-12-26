/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile.FamWsPrimeLim

set_option autoImplicit false

/-!
# The profile of the oscillating solution: `Fam.ws_deriv`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.ws_deriv {R : ℝ} (hR : 0 < R) : ∀ᶠ i in l, ∀ y, 0 < y → y ≤ R → HasDerivAt (ws e t a a₁ Ψ i) (ws' e t a a₁ Ψ i y) y := by
  filter_upwards [H.range hR, H.phase_deriv hR] with i ⟨h1, h2, h3, _, _, h6⟩ hd y y0 yR
  obtain ⟨q1, q2⟩ := h6 y y0 yR
  have m : pn e t a₁ i y ∈ Icc (t i) ρ := ⟨q1.le, q2.le⟩
  have g : 0 < gap (a i) (pn e t a₁ i y) := lt_of_lt_of_le (mul_pos H.hc (by linarith)) (h1.turn.lower m)
  have A := ((h1.turn.coef.ampl_deriv m g).comp y (pn_deriv i y)).ofReal_comp
  have P := (((hd y y0 yR).ofReal_comp.const_mul I).neg).cexp
  refine ((A.mul P).const_mul (√(un e t a₁ i) : ℂ)).congr_deriv ?_
  simp only [ws', Function.comp_apply, Pi.neg_apply]
  push_cast
  ring

end

end QOU.TaylorWoodward.TurningPoint
