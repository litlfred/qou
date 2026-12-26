/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamPhaseDeriv

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.phase_close`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.phase_close {R : ℝ} (hR : 0 < R) : ∀ᶠ i in l, ∀ y, 0 < y → y ≤ R →
    |Ψ i (pn e t a₁ i y) - 2 / 3 * y ^ (3 / 2 : ℝ)| ≤ √(2 * (C / c ^ 2 * R ^ 2) + 25 * (R + C / c ^ 2 * R ^ 2) ^ 2) * R * un e t a₁ i ^ 1 := by
  filter_upwards [H.range hR, H.angle_close hR, H.phase_deriv hR] with i ⟨h1, h2, h3, h4, h5, h6⟩ ha hd y y0 yR
  set B := √(2 * (C / c ^ 2 * R ^ 2) + 25 * (R + C / c ^ 2 * R ^ 2) ^ 2) with hB
  have B0 : 0 ≤ B := Real.sqrt_nonneg _
  set F : ℝ → ℝ := fun y => Ψ i (pn e t a₁ i y) - 2 / 3 * y ^ (3 / 2 : ℝ) with hF
  have d : ∀ z, 0 < z → z ≤ R → HasDerivAt F (angl (a i) (pn e t a₁ i z) / un e t a₁ i - √z) z := fun z z0 zR => by
    refine ((hd z z0 zR).sub ((Real.hasDerivAt_rpow_const (p := 3 / 2) (Or.inl z0.ne')).const_mul (2 / 3))).congr_deriv ?_
    rw [Real.sqrt_eq_rpow, show (3 / 2 - 1 : ℝ) = 1 / 2 by norm_num]; ring
  have lip : ∀ z ∈ Ioo 0 y, |F y - F z| ≤ B * un e t a₁ i * R := fun z hz => by
    have sub : ∀ x ∈ uIcc z (z + (y - z)), 0 < x ∧ x ≤ R := fun x hx => by
      rw [add_sub_cancel, uIcc_of_le hz.2.le] at hx; exact ⟨by linarith [hz.1, hx.1], by linarith [hx.2]⟩
    have := sub_le_of_deriv (s := z) (t := y - z) (fun x hx => d x (sub x hx).1 (sub x hx).2) (fun x hx => ha x (sub x hx).1 (sub x hx).2)
    rw [add_sub_cancel] at this
    refine this.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
    rw [abs_of_pos (by linarith [hz.2])]; linarith [hz.1]
  have F0 : Tendsto F (𝓝[>] 0) (𝓝 0) := by
    have k1 : Tendsto (pn e t a₁ i) (𝓝[>] 0) (𝓝[>] t i) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have := (pn_deriv (e := e) (t := t) (a₁ := a₁) i 0).continuousAt.tendsto
        rw [show pn e t a₁ i 0 = t i by simp [pn, pt]] at this
        exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [Ioc_mem_nhdsGT hR] with x hx using (h6 x hx.1 hx.2).1
    have k2 : Tendsto (fun y : ℝ => 2 / 3 * y ^ (3 / 2 : ℝ)) (𝓝[>] 0) (𝓝 0) := by
      have := ((Real.continuousAt_rpow_const (0 : ℝ) (3 / 2) (Or.inr (by norm_num))).tendsto.const_mul (2 / 3)).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      rwa [Real.zero_rpow (by norm_num), mul_zero] at this
    simpa using (h1.start.comp k1).sub k2
  have lim := (tendsto_const_nhds (x := F y)).sub F0
  rw [sub_zero] at lim
  refine le_of_tendsto lim.abs ?_ |>.trans (le_of_eq (by ring : B * un e t a₁ i * R = B * R * un e t a₁ i ^ 1))
  filter_upwards [Ioo_mem_nhdsGT y0] with z hz using lip z hz

end

end QOU.TaylorWoodward.TurningPoint
