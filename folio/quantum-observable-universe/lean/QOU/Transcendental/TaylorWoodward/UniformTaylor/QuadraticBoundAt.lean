/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Topology.Compactness.Compact
import Mathlib.Analysis.Calculus.ContDiff.Comp

set_option autoImplicit false

/-! # Uniform second-order bounds near a compact set of parameters -/

namespace MathlibExt

open Topology Filter Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- the bound nearLabels one parameter -/
theorem quadratic_bound_at {Ψ : ℝ × E → ℝ} {y₀ : E} (h2 : ContDiffAt ℝ 2 Ψ (0, y₀))
    (h0 : ∀ᶠ y in 𝓝 y₀, Ψ (0, y) = 0) (h1 : ∀ᶠ y in 𝓝 y₀, HasDerivAt (fun h => Ψ (h, y)) 0 0) :
    ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝 y₀, ∀ h : ℝ, |h| < δ → |Ψ (h, y)| ≤ C * h ^ 2 := by
  have hf : ContDiffAt ℝ 1 (fderiv ℝ Ψ) (0, y₀) := h2.fderiv_right (by norm_num)
  obtain ⟨K, t, ht, hK⟩ := hf.exists_lipschitzOnWith
  have hd : ∀ᶠ z in 𝓝 ((0 : ℝ), y₀), DifferentiableAt ℝ Ψ z :=
    (h2.eventually (by simp)).mono fun z hz => hz.differentiableAt (by norm_num)
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 (inter_mem ht hd)
  refine ⟨K, K.2, ε, hε, ?_⟩
  filter_upwards [h0, h1, Metric.ball_mem_nhds y₀ hε] with y e0 e1 hy h hh
  have mem : ∀ s : ℝ, |s| < ε → ((s, y) : ℝ × E) ∈ t ∧ DifferentiableAt ℝ Ψ (s, y) := fun s hs =>
    hb (by rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]; exact ⟨by simpa using hs, hy⟩)
  have der : ∀ s : ℝ, |s| < ε → HasDerivAt (fun h => Ψ (h, y)) (fderiv ℝ Ψ (s, y) (1, 0)) s := fun s hs =>
    (mem s hs).2.hasFDerivAt.comp_hasDerivAt s ((hasDerivAt_id s).prodMk (hasDerivAt_const s y))
  have z0 : fderiv ℝ Ψ (0, y) (1, 0) = 0 := (der 0 (by simpa using hε)).unique e1
  have bd : ∀ s ∈ uIcc 0 h, ‖fderiv ℝ Ψ (s, y) (1, 0)‖ ≤ K * |h| := by
    intro s hs
    have hs' : |s| ≤ |h| := by simpa using abs_sub_left_of_mem_uIcc hs
    have q := hK.dist_le_mul _ (mem s (hs'.trans_lt hh)).1 _ (mem 0 (by simpa using hε)).1
    calc ‖fderiv ℝ Ψ (s, y) (1, 0)‖ = ‖(fderiv ℝ Ψ (s, y) - fderiv ℝ Ψ (0, y)) (1, 0)‖ := by
          rw [ContinuousLinearMap.sub_apply, z0, sub_zero]
      _ ≤ ‖fderiv ℝ Ψ (s, y) - fderiv ℝ Ψ (0, y)‖ * ‖((1 : ℝ), (0 : E))‖ := ContinuousLinearMap.le_opNorm _ _
      _ ≤ (K * |s|) * 1 := by
          have n1 : ‖((1 : ℝ), (0 : E))‖ ≤ 1 := by simp [Prod.norm_def]
          have n2 : dist ((s, y) : ℝ × E) (0, y) = |s| := by simp [Prod.dist_eq]
          rw [n2, dist_eq_norm] at q
          exact mul_le_mul q n1 (norm_nonneg _) (by positivity)
      _ ≤ _ := by rw [mul_one]; gcongr
  have fin := (convex_uIcc (0 : ℝ) h).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f := fun h => Ψ (h, y)) (fun s hs => (der s (lt_of_le_of_lt (by simpa using abs_sub_left_of_mem_uIcc hs) hh)).hasDerivWithinAt) bd
    left_mem_uIcc right_mem_uIcc
  simp only [e0, sub_zero, Real.norm_eq_abs] at fin
  rw [← sq_abs h]; linarith

end MathlibExt
