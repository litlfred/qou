/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile.FamWsLim

set_option autoImplicit false

/-!
# The profile of the oscillating solution: `Fam.coef_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.coef_lim {Z : ℝ} (hZ : 0 < Z) :
    Tendsto (fun p : ι × ℝ => a p.1 (pn e t a₁ p.1 p.2) * (a₁ p.1 (pn e t a₁ p.1 p.2) / slp (t p.1) (a₁ p.1))) (l ×ˢ 𝓝 Z) (𝓝 (-(1 / 2))) := by
  have near : ∀ᶠ p : ι × ℝ in l ×ˢ 𝓝 Z, 0 < p.2 ∧ p.2 ≤ 2 * Z :=
    tendsto_snd.eventually ((lt_mem_nhds hZ).and ((gt_mem_nhds (by linarith : Z < 2 * Z)).mono fun _ h => h.le))
  have ha : Tendsto (fun p : ι × ℝ => a p.1 (pn e t a₁ p.1 p.2)) (l ×ˢ 𝓝 Z) (𝓝 1) := by
    refine tendsto_iff_norm_sub_tendsto_zero.2 (squeeze_zero' (g := fun p => C * (e p.1 / un e t a₁ p.1 * (2 * Z))) (Eventually.of_forall fun _ => norm_nonneg _) ?_ ?_)
    · filter_upwards [near, tendsto_fst.eventually (H.range (by linarith : 0 < 2 * Z))] with p ⟨p1, p2⟩ ⟨h1, h2, h3, _, _, h6⟩
      obtain ⟨q1, q2⟩ := h6 p.2 p1 p2
      have := sub_le_of_deriv (f := a p.1) (s := t p.1) (t := pn e t a₁ p.1 p.2 - t p.1) (E := C) (fun x hx => h1.turn.coef.d0 x ?_) (fun x hx => h1.turn.coef.b1 x ?_)
      · rw [add_sub_cancel, h1.turn.one, abs_of_pos (by linarith : 0 < pn e t a₁ p.1 p.2 - t p.1)] at this
        refine this.trans (mul_le_mul_of_nonneg_left ?_ (by linarith [H.hC]))
        have e0 : pn e t a₁ p.1 p.2 - t p.1 = e p.1 / un e t a₁ p.1 * p.2 := by simp [pn, pt, un]
        rw [e0]
        exact mul_le_mul_of_nonneg_left p2 (div_nonneg h1.e0.le h3.le)
      all_goals
        rw [add_sub_cancel, uIcc_of_le q1.le] at hx
        exact ⟨hx.1, hx.2.trans q2.le⟩
    · simpa using (((H.ratio_lim.comp tendsto_fst).mul_const (2 * Z)).const_mul C)
  have hb : Tendsto (fun p : ι × ℝ => a₁ p.1 (pn e t a₁ p.1 p.2) / slp (t p.1) (a₁ p.1)) (l ×ˢ 𝓝 Z) (𝓝 (-(1 / 2))) := by
    refine tendsto_iff_norm_sub_tendsto_zero.2 (squeeze_zero' (g := fun p => C * (e p.1 / un e t a₁ p.1 * (2 * Z)) / (2 * c)) (Eventually.of_forall fun _ => norm_nonneg _) ?_ ?_)
    · filter_upwards [near, tendsto_fst.eventually (H.range (by linarith : 0 < 2 * Z))] with p ⟨p1, p2⟩ ⟨h1, h2, h3, _, _, h6⟩
      obtain ⟨q1, q2⟩ := h6 p.2 p1 p2
      have := sub_le_of_deriv (f := a₁ p.1) (s := t p.1) (t := pn e t a₁ p.1 p.2 - t p.1) (E := C) (fun x hx => h1.turn.coef.d1 x ?_) (fun x hx => h1.turn.coef.b2 x ?_)
      · obtain ⟨s1, s2⟩ := h1.slp_mem h2
        have hc := H.hc
        have hC := H.hC
        have s0 : 0 < slp (t p.1) (a₁ p.1) := by linarith
        have e1 : a₁ p.1 (pn e t a₁ p.1 p.2) / slp (t p.1) (a₁ p.1) - -(1 / 2) =
            (a₁ p.1 (pn e t a₁ p.1 p.2) - a₁ p.1 (t p.1)) / slp (t p.1) (a₁ p.1) := by
          have : a₁ p.1 (t p.1) = -(slp (t p.1) (a₁ p.1) / 2) := by rw [slp]; ring
          rw [this]; field_simp
        rw [add_sub_cancel, abs_of_pos (by linarith : 0 < pn e t a₁ p.1 p.2 - t p.1)] at this
        rw [e1, Real.norm_eq_abs, abs_div, abs_of_pos s0]
        have e0 : pn e t a₁ p.1 p.2 - t p.1 = e p.1 / un e t a₁ p.1 * p.2 := by simp [pn, pt, un]
        have r0 : 0 ≤ e p.1 / un e t a₁ p.1 := div_nonneg h1.e0.le h3.le
        refine div_le_div₀ (by positivity) (this.trans (mul_le_mul_of_nonneg_left ?_ (by linarith))) (by positivity) s1
        rw [e0]
        exact mul_le_mul_of_nonneg_left p2 r0
      all_goals
        rw [add_sub_cancel, uIcc_of_le q1.le] at hx
        exact ⟨hx.1, hx.2.trans q2.le⟩
    · simpa using ((((H.ratio_lim.comp tendsto_fst).mul_const (2 * Z)).const_mul C).div_const (2 * c))
  simpa using ha.mul hb

end

end QOU.TaylorWoodward.TurningPoint
