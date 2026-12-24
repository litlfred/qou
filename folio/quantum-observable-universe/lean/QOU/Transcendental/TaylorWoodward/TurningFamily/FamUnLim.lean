/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamTLe

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.un_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.un_lim : Tendsto (un e t a₁) l (𝓝 0) := by
  have k : Tendsto (fun i => (2 * C * e i) ^ (1 / 3 : ℝ)) l (𝓝 0) := by
    have := (H.lim.const_mul (2 * C)).rpow_const (p := (1 / 3 : ℝ)) (Or.inr (by norm_num))
    simpa using this
  refine squeeze_zero' ?_ ?_ k
  · filter_upwards [H.loc, H.t_le] with i h ht using (h.unit_pos ht).le
  · filter_upwards [H.loc, H.t_le] with i h ht
    obtain ⟨s1, s2⟩ := h.slp_mem ht
    have := H.hc
    exact Real.rpow_le_rpow (mul_nonneg (by linarith) h.e0.le) (mul_le_mul_of_nonneg_right s2 h.e0.le) (by norm_num)

end

end QOU.TaylorWoodward.TurningPoint
