/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile.FamWsDeriv

set_option autoImplicit false

/-!
# The profile of the oscillating solution: `Fam.quot_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

/-- the difference quotient -/
theorem Fam.quot_lim {Z : ℝ} (hZ : 0 < Z) {x : ι → ℝ} (hx : Tendsto x l (𝓝 Z)) :
    Tendsto (fun i => (ws e t a a₁ Ψ i (x i + un e t a₁ i) - ws e t a a₁ Ψ i (x i)) / un e t a₁ i) l (𝓝 (prof' Z)) := by
  rw [Metric.tendsto_nhds]
  intro η hη
  obtain ⟨P, hP, Q, hQ, hPQ⟩ := eventually_prod_iff.1 ((Metric.tendsto_nhds.1 (H.ws'_lim hZ)) (η / 2) (by linarith))
  obtain ⟨r, r0, hr⟩ := Metric.eventually_nhds_iff_ball.1 hQ
  have hx' : Tendsto (fun i => x i + un e t a₁ i) l (𝓝 Z) := by simpa using hx.add H.un_lim
  have b : Metric.ball Z (min r (Z / 2)) ∈ 𝓝 Z := Metric.ball_mem_nhds _ (lt_min r0 (by linarith))
  filter_upwards [hP, hx b, hx' b, H.un_pos, H.ws_deriv (by linarith : 0 < 2 * Z)] with i h1 h2 h3 h4 h5
  set δ := un e t a₁ i with hδ
  have sub : ∀ y ∈ Icc (x i) (x i + δ), y ∈ Metric.ball Z (min r (Z / 2)) := fun y hy => (convex_ball Z _).ordConnected.out h2 h3 hy
  have pos : ∀ y ∈ Icc (x i) (x i + δ), 0 < y ∧ y ≤ 2 * Z := fun y hy => by
    have := (Metric.mem_ball.1 (sub y hy)).trans_le (min_le_right _ _)
    rw [Real.dist_eq, abs_lt] at this
    constructor <;> linarith
  have key := (convex_Icc (x i) (x i + δ)).norm_image_sub_le_of_norm_hasDerivWithin_le (f := fun y => ws e t a a₁ Ψ i y - y * prof' Z) (C := η / 2)
    (f' := fun y => ws' e t a a₁ Ψ i y - prof' Z)
    (fun y hy => (((h5 y (pos y hy).1 (pos y hy).2).sub (((hasDerivAt_id y).ofReal_comp.mul_const (prof' Z)).congr_deriv (by simp)))).hasDerivWithinAt)
    (fun y hy => by
      have := hPQ h1 (hr y (Metric.ball_subset_ball (min_le_left _ _) (sub y hy)))
      rw [dist_eq_norm] at this; exact this.le)
    (left_mem_Icc.2 (by linarith)) (right_mem_Icc.2 (by linarith))
  have d0 : (δ : ℂ) ≠ 0 := ofReal_ne_zero.2 h4.ne'
  rw [dist_eq_norm, div_sub' d0, norm_div, norm_real, Real.norm_eq_abs, abs_of_pos h4, div_lt_iff₀ h4]
  have e1 : ws e t a a₁ Ψ i (x i + δ) - ws e t a a₁ Ψ i (x i) - δ * prof' Z =
      ws e t a a₁ Ψ i (x i + δ) - ((x i + δ : ℝ) : ℂ) * prof' Z - (ws e t a a₁ Ψ i (x i) - x i * prof' Z) := by push_cast; ring
  rw [e1]
  refine key.trans_lt ?_
  rw [add_sub_cancel_left, Real.norm_eq_abs, abs_of_pos h4]
  nlinarith

end

end QOU.TaylorWoodward.TurningPoint
