/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamUnPos

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.ratio_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.ratio_lim : Tendsto (fun i => e i / un e t a₁ i) l (𝓝 0) := by
  have k : Tendsto (fun i => un e t a₁ i ^ 2 / (2 * c)) l (𝓝 0) := by
    simpa using (H.un_lim.pow 2).div_const (2 * c)
  have := H.hc
  refine squeeze_zero' ?_ ?_ k
  · filter_upwards [H.loc, H.t_le] with i h ht using div_nonneg h.e0.le (h.unit_pos ht).le
  · filter_upwards [H.loc, H.t_le] with i h ht
    rw [un, h.ratio ht]
    exact div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) (h.slp_mem ht).1

end

end QOU.TaylorWoodward.TurningPoint
