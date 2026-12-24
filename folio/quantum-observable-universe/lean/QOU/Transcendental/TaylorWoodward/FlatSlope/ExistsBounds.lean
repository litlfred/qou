/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatSlope.CoDeriv

set_option autoImplicit false

/-!
# The slope of the cosine at a flat tetrahedron: `exists_bounds`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

/-- all bounds near a flat tetrahedron -/
structure Bounds (y₀ : EdgeSpace) (p σ C c ρ : ℝ) : Prop where
  hC : 1 ≤ C
  hc : 0 < c
  hρ : 0 < ρ
  smooth : ∀ z ∈ Metric.ball y₀ (2 * ρ), Faces4 z ∧ DifferentiableAt ℝ edgeCos z ∧ DifferentiableAt ℝ (dx edgeCos) z ∧ DifferentiableAt ℝ (dx (dx edgeCos)) z
  b1 : ∀ z ∈ Metric.ball y₀ (2 * ρ), |dx edgeCos z| ≤ C ∧ |dx (dx edgeCos) z| ≤ C ∧ |dx (dx (dx edgeCos)) z| ≤ C
  slope : ∀ z ∈ Metric.ball y₀ (2 * ρ), p * (σ * dx edgeCos z) ≤ -c
  pos : ∀ z ∈ Metric.ball y₀ (2 * ρ), 0 ≤ p * edgeCos z
  lip : ∀ z ∈ Metric.ball y₀ (2 * ρ), |edgeCos z - edgeCos y₀| ≤ C * dist z y₀

theorem exists_bounds (F : Faces4 y₀) (g : gram y₀ = 0) (S : Signs y₀ p q r) (R : ℝ) (hR : 0 < R) : ∃ C c ρ, ρ < R ∧ Bounds y₀ p (-(q * r)) C c ρ := by
  have contDiffAt_dx : ∀ {n : ℕ} {f : EdgeSpace → ℝ} {y : EdgeSpace}, ContDiffAt ℝ (n + 1 : ℕ) f y → ContDiffAt ℝ n (dx f) y := fun {n _ _} h =>
    (h.fderiv_right (m := n) (by norm_cast)).clm_apply contDiffAt_const
  have sm : ∀ z, Faces4 z → ContDiffAt ℝ (3 : ℕ) edgeCos z ∧ ContDiffAt ℝ (2 : ℕ) (dx edgeCos) z ∧ ContDiffAt ℝ (1 : ℕ) (dx (dx edgeCos)) z ∧ ContDiffAt ℝ (0 : ℕ) (dx (dx (dx edgeCos))) z := fun z hz => by
    have h3 : ContDiffAt ℝ (3 : ℕ) edgeCos z := by exact_mod_cast contDiffAt_csF (n := (3 : ℕ)) hz.dom
    have h2 := contDiffAt_dx (n := 2) h3
    have h1 := contDiffAt_dx (n := 1) h2
    exact ⟨h3, h2, h1, contDiffAt_dx (n := 0) h1⟩
  obtain ⟨s3, s2, s1, s0⟩ := sm y₀ F
  have w := flatSlope_pos F
  have bd : ∀ {f : EdgeSpace → ℝ}, ContinuousAt f y₀ → ∀ᶠ z in 𝓝 y₀, |f z| ≤ |f y₀| + 1 := fun hf =>
    (hf.abs.eventually (gt_mem_nhds (lt_add_one _))).mono fun _ h => h.le
  have sl : ∀ᶠ z in 𝓝 y₀, p * (-(q * r) * dx edgeCos z) < -(flatSlope y₀ / 2) := by
    have c : ContinuousAt (fun z => p * (-(q * r) * dx edgeCos z)) y₀ := (s2.continuousAt.const_mul _).const_mul p
    refine c.eventually (gt_mem_nhds ?_)
    dsimp only; rw [slope_flat F g S]; linarith
  have ps : ∀ᶠ z in 𝓝 y₀, 0 < p * edgeCos z := by
    have c : ContinuousAt (fun z => p * edgeCos z) y₀ := s3.continuousAt.const_mul p
    refine c.eventually (lt_mem_nhds ?_)
    dsimp only; rw [S.c01, S.sq.1]; norm_num
  obtain ⟨L, U, hU, hL⟩ := ((s3.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ (3 : ℕ))).exists_lipschitzOnWith)
  have af : ∀ᶠ z in 𝓝 y₀, Faces4 z := isOpen_faces4.mem_nhds F
  have uf : ∀ᶠ z in 𝓝 y₀, z ∈ U := hU
  obtain ⟨ε, ε0, hε⟩ := Metric.eventually_nhds_iff_ball.1 ((((af.and (bd s2.continuousAt)).and (bd s1.continuousAt)).and
    (bd s0.continuousAt)).and ((sl.and ps).and uf))
  set C := max 1 (max (|dx edgeCos y₀| + 1) (max (|dx (dx edgeCos) y₀| + 1) (max (|dx (dx (dx edgeCos)) y₀| + 1) L))) with hC
  have c0 : 1 ≤ C := le_max_left _ _
  have c1 : |dx edgeCos y₀| + 1 ≤ C := (le_max_left _ _).trans (le_max_right _ _)
  have c2 : |dx (dx edgeCos) y₀| + 1 ≤ C := (le_max_left _ _).trans ((le_max_right _ _).trans (le_max_right _ _))
  have c3 : |dx (dx (dx edgeCos)) y₀| + 1 ≤ C := (le_max_left _ _).trans ((le_max_right _ _).trans ((le_max_right _ _).trans (le_max_right _ _)))
  have c4 : (L : ℝ) ≤ C := (le_max_right _ _).trans ((le_max_right _ _).trans ((le_max_right _ _).trans (le_max_right _ _)))
  have r0 : 0 < min (ε / 2) (R / 2) := lt_min (by linarith) (by linarith)
  have sub : Metric.ball y₀ (2 * min (ε / 2) (R / 2)) ⊆ Metric.ball y₀ ε := Metric.ball_subset_ball (by linarith [min_le_left (ε / 2) (R / 2)])
  refine ⟨C, flatSlope y₀ / 2, min (ε / 2) (R / 2), by linarith [min_le_right (ε / 2) (R / 2)], c0, by linarith, r0, fun z hz => ?_, fun z hz => ?_, fun z hz => ?_, fun z hz => ?_, fun z hz => ?_⟩ <;>
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, ⟨h5, h6⟩, h7⟩ := hε z (sub hz)
  · obtain ⟨t3, t2, t1, _⟩ := sm z h1
    exact ⟨h1, t3.differentiableAt (by norm_num), t2.differentiableAt (by norm_num), t1.differentiableAt (by norm_num)⟩
  · exact ⟨h2.trans c1, h3.trans c2, h4.trans c3⟩
  · exact h5.le
  · exact h6.le
  · have := hL.dist_le_mul z h7 y₀ (mem_of_mem_nhds hU)
    rw [Real.dist_eq] at this
    exact this.trans (mul_le_mul_of_nonneg_right c4 dist_nonneg)

end EdgeSpace

end

end QOU.TaylorWoodward
