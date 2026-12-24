/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem

set_option autoImplicit false

/-!
# Existence of the turning point

A coefficient close to one with a slope bounded away from zero takes the value one nearby.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Filter Topology

noncomputable section

/-- a coefficient near one, with a slope bounded away from zero, has a turning point near zero -/
theorem exists_turn {C c ρ M e : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ} (hc : 0 < c) (hC : 1 ≤ C) (e0 : 0 < e) (M0 : 0 < M) (hM : M / c * e < ρ)
    (d0 : ∀ x ∈ Icc (-ρ) ρ, HasDerivAt a (a₁ x) x) (d1 : ∀ x ∈ Icc (-ρ) ρ, HasDerivAt a₁ (a₂ x) x) (d2 : ∀ x ∈ Icc (-ρ) ρ, HasDerivAt a₂ (a₃ x) x)
    (b1 : ∀ x ∈ Icc (-ρ) ρ, |a₁ x| ≤ C) (b2 : ∀ x ∈ Icc (-ρ) ρ, |a₂ x| ≤ C) (b3 : ∀ x ∈ Icc (-ρ) ρ, |a₃ x| ≤ C)
    (pos : ∀ x ∈ Icc (-ρ) ρ, 0 ≤ a x) (slope : ∀ x ∈ Icc (-ρ) ρ, a₁ x ≤ -c) (h0 : |a 0 - 1| ≤ M * e) :
    ∃ t, |t| ≤ M / c * e ∧ Turn C c ρ t a a₁ a₂ a₃ ∧ (∀ s, 0 ≤ s → s ≤ ρ → |a s - 1 - a₁ t * (s - t)| ≤ C * (s - t) ^ 2) ∧ ∀ s, -ρ ≤ s → s ≤ ρ → a s = 1 → s = t := by
  set r := M / c * e with hr
  have r0 : 0 < r := by positivity
  have cr : c * r = M * e := by rw [hr]; field_simp
  have sub : Icc (-r) r ⊆ Icc (-ρ) ρ := Icc_subset_Icc (by linarith) hM.le
  -- the slope as a difference
  have dec : ∀ x y, -ρ ≤ x → x ≤ y → y ≤ ρ → a y - a x ≤ -c * (y - x) := fun x y hx hxy hy => by
    rcases hxy.eq_or_lt with rfl | hxy
    · simp
    · have mem : ∀ z ∈ Icc x y, z ∈ Icc (-ρ) ρ := fun z hz => ⟨hx.trans hz.1, hz.2.trans hy⟩
      obtain ⟨z, hz, h⟩ := exists_hasDerivAt_eq_slope a a₁ hxy (fun z hz => (d0 z (mem z hz)).continuousAt.continuousWithinAt)
        (fun z hz => d0 z (mem z ⟨hz.1.le, hz.2.le⟩))
      have := slope z (mem z ⟨hz.1.le, hz.2.le⟩)
      rw [h, div_le_iff₀ (by linarith)] at this
      exact this
  have b := abs_le.1 h0
  have hl : 1 ≤ a (-r) := by
    have := dec (-r) 0 (by linarith) (by linarith) (by linarith)
    linarith
  have hu : a r ≤ 1 := by
    have := dec 0 r (by linarith) r0.le (by linarith)
    linarith
  obtain ⟨t, ht, at1⟩ := intermediate_value_Icc' (by linarith : -r ≤ r) (fun x hx => (d0 x (sub hx)).continuousAt.continuousWithinAt) ⟨hu, hl⟩
  have tm := sub ht
  refine ⟨t, abs_le.2 ht, ⟨⟨fun x hx => d0 x ⟨tm.1.trans hx.1, hx.2⟩, fun x hx => d1 x ⟨tm.1.trans hx.1, hx.2⟩, fun x hx => d2 x ⟨tm.1.trans hx.1, hx.2⟩,
    fun x hx => ?_, fun x hx => b1 x ⟨tm.1.trans hx.1, hx.2⟩, fun x hx => b2 x ⟨tm.1.trans hx.1, hx.2⟩, fun x hx => b3 x ⟨tm.1.trans hx.1, hx.2⟩⟩, at1,
    fun x hx => pos x ⟨tm.1.trans hx.1, hx.2⟩, fun x hx => slope x ⟨tm.1.trans hx.1, hx.2⟩, hc, hC⟩, fun s s0 sρ => ?_, fun s s1 s2 hs => ?_⟩
  · rw [abs_of_nonneg (pos x ⟨tm.1.trans hx.1, hx.2⟩)]
    have := dec t x tm.1 hx.1 hx.2
    have := mul_nonneg hc.le (sub_nonneg.2 hx.1)
    linarith
  · have mem : ∀ x ∈ uIcc t (t + (s - t)), x ∈ Icc (-ρ) ρ := fun x hx => by
      rw [add_sub_cancel] at hx
      exact (convex_Icc (-ρ) ρ).ordConnected.uIcc_subset tm ⟨by linarith, sρ⟩ hx
    have := taylor_one (s := t) (t := s - t) (by linarith : 0 ≤ C) (fun x hx => d0 x (mem x hx)) (fun x hx => d1 x (mem x hx)) (fun x hx => b2 x (mem x hx))
    rw [add_sub_cancel, at1] at this
    rwa [mul_comm (a₁ t)]
  · rcases le_total s t with h | h
    · have := dec s t s1 h tm.2
      have : c * (t - s) ≤ 0 := by linarith
      nlinarith
    · have := dec t s tm.1 h s2
      nlinarith

end

end QOU.TaylorWoodward.TurningPoint
