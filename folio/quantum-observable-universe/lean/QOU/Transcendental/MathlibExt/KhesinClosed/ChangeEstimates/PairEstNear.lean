import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.PairEstMono

/-!
# Estimates under a change of charts: `pairEst_near`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 pairEst_near
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

section compact

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup W]
  [NormedSpace ℝ W]

lemma pairEst_near {f : V → W} {x : V} (h : ContDiffAt ℝ 2 f x) :
    ∃ C : ℝ, ∀ᶠ p in 𝓝 (x, x), PairEst f C p.1 p.2 := by
  have h1 : ContDiffAt ℝ 1 (fderiv ℝ f) x := h.fderiv_right (m := 1) le_rfl
  obtain ⟨D, s, hs, hD⟩ := h1.exists_lipschitzOnWith
  obtain ⟨B, hB0, hB⟩ : ∃ B : ℝ, 0 ≤ B ∧ ∀ᶠ z in 𝓝 x, ‖fderiv ℝ f z‖ ≤ B :=
    ⟨‖fderiv ℝ f x‖ + 1, by positivity,
      (h1.continuousAt.norm.eventually_lt_const (lt_add_one _)).mono fun _ h => h.le⟩
  have hd : ∀ᶠ z in 𝓝 x, DifferentiableAt ℝ f z :=
    ((h.eventually (by simp)).mono fun z hz => hz.differentiableAt (by norm_num))
  obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff_ball.1 ((hB.and hd).and hs)
  refine ⟨B + D, ?_⟩
  have hball : Metric.ball x ε ×ˢ Metric.ball x ε ∈ 𝓝 (x, x) :=
    prod_mem_nhds (Metric.ball_mem_nhds x hε) (Metric.ball_mem_nhds x hε)
  filter_upwards [hball] with ⟨y, z⟩ ⟨hy, hz⟩
  have hD0 : (0 : ℝ) ≤ D := D.2
  have hc := convex_ball x ε
  have h2 : ∀ u ∈ Metric.ball x ε, ∀ v ∈ Metric.ball x ε,
      ‖fderiv ℝ f u - fderiv ℝ f v‖ ≤ D * ‖u - v‖ := fun u hu v hv => by
    have := hD.dist_le_mul u (hb u hu).2 v (hb v hv).2
    rwa [dist_eq_norm, dist_eq_norm] at this
  refine ⟨?_, (hb y hy).1.1.trans (by linarith), (h2 y hy z hz).trans (by gcongr; linarith), ?_⟩
  · refine (hc.norm_image_sub_le_of_norm_fderiv_le (fun u hu => (hb u hu).1.2)
      (fun u hu => (hb u hu).1.1) hz hy).trans (by gcongr; linarith)
  · have hsub : segment ℝ z y ⊆ Metric.ball x ε := hc.segment_subset hz hy
    have h3 := (convex_segment z y).norm_image_sub_le_of_norm_hasFDerivWithin_le'
      (f := f) (f' := fderiv ℝ f) (φ := fderiv ℝ f y) (C := D * ‖y - z‖)
      (fun u hu => (hb u (hsub hu)).1.2.hasFDerivAt.hasFDerivWithinAt)
      (fun u hu => (h2 u (hsub hu) y hy).trans (mul_le_mul_of_nonneg_left (by
        rw [norm_sub_rev y z]
        exact norm_sub_le_of_mem_segment (segment_symm ℝ z y ▸ hu)) hD0)) (left_mem_segment ℝ z y)
            (right_mem_segment ℝ z y)
    refine h3.trans ?_
    rw [mul_assoc, ← pow_two]
    gcongr; linarith

end compact

end MathlibExt.KhesinClosed
