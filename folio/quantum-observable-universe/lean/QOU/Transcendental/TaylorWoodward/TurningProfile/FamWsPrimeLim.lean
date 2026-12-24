/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile.FamCoefLim

set_option autoImplicit false

/-!
# The profile of the oscillating solution: `Fam.ws'_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.ws'_lim {Z : ℝ} (hZ : 0 < Z) : Tendsto (fun p : ι × ℝ => ws' e t a a₁ Ψ p.1 p.2) (l ×ˢ 𝓝 Z) (𝓝 (prof' Z)) := by
  have k1 := ((H.coef_lim hZ).div_const 2).mul ((H.gap_lim hZ).rpow_const (p := -(5 / 4)) (Or.inl hZ.ne'))
  have k2 := (H.ampl_lim hZ).mul (H.angle_lim hZ)
  have k := ((((continuous_ofReal.tendsto _).comp k1).sub (((continuous_ofReal.tendsto _).comp k2).const_mul I)).mul (H.exp_lim hZ))
  rw [show (-(1 / 2) / 2 : ℝ) = -(1 / 4) by norm_num] at k
  refine k.congr' ?_
  filter_upwards [H.gap_pos hZ, tendsto_fst.eventually H.loc, tendsto_fst.eventually H.t_le] with p ⟨h1, h2⟩ h3 h4
  have hw : 0 < slp (t p.1) (a₁ p.1) := by linarith [h3.slp_mem h4, H.hc]
  have r : e p.1 / un e t a₁ p.1 = un e t a₁ p.1 ^ 2 / slp (t p.1) (a₁ p.1) := h3.ratio h4
  have e1 : a p.1 (pn e t a₁ p.1 p.2) * (a₁ p.1 (pn e t a₁ p.1 p.2) / slp (t p.1) (a₁ p.1)) / 2 * (gap (a p.1) (pn e t a₁ p.1 p.2) / un e t a₁ p.1 ^ 2) ^ (-(5 / 4) : ℝ) =
      √(un e t a₁ p.1) * (a p.1 (pn e t a₁ p.1 p.2) * a₁ p.1 (pn e t a₁ p.1 p.2) / 2 * gap (a p.1) (pn e t a₁ p.1 p.2) ^ (-(5 / 4) : ℝ) * (e p.1 / un e t a₁ p.1)) := by
    rw [r, scale_rpow h2 h1, Real.sqrt_eq_rpow, show (-2 * -(5 / 4) : ℝ) = 1 / 2 + (2 : ℕ) by norm_num, Real.rpow_add h1, Real.rpow_natCast]
    ring
  simp only [Function.comp_apply, ws']
  rw [e1]
  push_cast
  ring

end

end QOU.TaylorWoodward.TurningPoint
