/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamPnLim

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.range`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

/-- everything is small, uniformly on `(0, R]` -/
theorem Fam.range {R : ℝ} (_ : 0 < R) : ∀ᶠ i in l, Local C c ρ T (e i) (t i) (a i) (a₁ i) (a₂ i) (a₃ i) (Ψ i) ∧ t i ≤ ρ ∧ 0 < un e t a₁ i ∧
    un e t a₁ i ≤ 1 ∧ 5 * (R + C / c ^ 2 * R ^ 2) * un e t a₁ i ^ 2 ≤ 1 ∧ ∀ y, 0 < y → y ≤ R → t i < pn e t a₁ i y ∧ pn e t a₁ i y < ρ := by
  have q : Tendsto (fun i => 5 * (R + C / c ^ 2 * R ^ 2) * un e t a₁ i ^ 2) l (𝓝 0) := by
    simpa using (H.un_lim.pow 2).const_mul (5 * (R + C / c ^ 2 * R ^ 2))
  filter_upwards [H.loc, H.t_le, H.un_pos, H.un_lim.eventually (gt_mem_nhds one_pos), q.eventually (gt_mem_nhds one_pos),
    (H.pn_lim tendsto_id (tendsto_const_nhds (x := R))).eventually (gt_mem_nhds H.hρ)] with i h1 h2 h3 h4 h5 h6
  refine ⟨h1, h2, h3, h4.le, h5.le, fun y y0 yR => ?_⟩
  have r : 0 < e i / un e t a₁ i := div_pos h1.e0 h3
  constructor
  · exact lt_add_of_pos_right _ (mul_pos r y0)
  · refine lt_of_le_of_lt ?_ h6
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_left yR r.le)

end

end QOU.TaylorWoodward.TurningPoint
