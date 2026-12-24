/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile.FamGapPos

set_option autoImplicit false

/-!
# The profile of the oscillating solution: `Fam.ampl_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.ampl_lim {Z : ℝ} (hZ : 0 < Z) :
    Tendsto (fun p : ι × ℝ => √(un e t a₁ p.1) * ampl (a p.1) (pn e t a₁ p.1 p.2)) (l ×ˢ 𝓝 Z) (𝓝 (Z ^ (-(1 / 4) : ℝ))) := by
  refine ((H.gap_lim hZ).rpow_const (p := -(1 / 4)) (Or.inl hZ.ne')).congr' ?_
  filter_upwards [H.gap_pos hZ] with p ⟨h1, h2⟩
  rw [scale_rpow h2 h1, ampl, Real.sqrt_eq_rpow, show (-2 * -(1 / 4) : ℝ) = 1 / 2 by norm_num, mul_comm]

end

end QOU.TaylorWoodward.TurningPoint
