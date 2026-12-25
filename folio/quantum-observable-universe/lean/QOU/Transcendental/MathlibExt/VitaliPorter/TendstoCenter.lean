import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.Complex.Schwarz

/-!
# `VitaliPorter`, step 1 of 4: `tendsto_center`

One archimedean step per module; the overview is in `VitaliPorter.lean`.

Archimedean step: T2 tendsto_center
-/

set_option autoImplicit false

namespace MathlibExt.VitaliPorter

open Filter Topology Metric Set

variable {ι : Type*} {l : Filter ι}

/-- One step: the values at the centre tend to 0. -/
theorem tendsto_center {F : ι → ℂ → ℂ} {c : ℂ} {R M : ℝ} (hR : 0 < R) (hM : 0 < M)
    (hd : ∀ᶠ i in l, DifferentiableOn ℂ (F i) (ball c R))
    (hb : ∀ᶠ i in l, ∀ z ∈ ball c R, ‖F i z‖ ≤ M)
    (h0 : ∃ᶠ h in 𝓝[≠] c, Tendsto (fun i => F i h) l (𝓝 0)) :
    Tendsto (fun i => F i c) l (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hnear : ∀ᶠ h in 𝓝[≠] c, dist h c < min R (ε * R / (6 * M)) :=
    eventually_nhdsWithin_of_eventually_nhds (ball_mem_nhds c (by positivity))
  obtain ⟨h, hh, hhc⟩ := (h0.and_eventually hnear).exists
  have hhR : h ∈ ball c R := lt_of_lt_of_le hhc (min_le_left _ _)
  filter_upwards [hd, hb, (Metric.tendsto_nhds.mp hh) (ε / 2) (by positivity)] with i hd hb hi
  have hmaps : MapsTo (F i) (ball c R) (ball (F i c) (3 * M)) := fun z hz => by
    rw [mem_ball, dist_eq_norm]
    have := norm_sub_le (F i z) (F i c)
    have := hb z hz
    have := hb c (mem_ball_self hR)
    linarith
  have h1 := Complex.dist_le_div_mul_dist_of_mapsTo_ball hd (hmaps.mono_right Metric.ball_subset_closedBall) hhR
  have h2 : 3 * M / R * dist h c < ε / 2 := by
    have := lt_of_lt_of_le hhc (min_le_right _ _)
    calc 3 * M / R * dist h c < 3 * M / R * (ε * R / (6 * M)) := by gcongr
      _ = ε / 2 := by field_simp; norm_num
  rw [dist_zero_right] at hi ⊢
  have h3 := norm_sub_norm_le (F i c) (F i h)
  rw [← dist_eq_norm, dist_comm] at h3
  linarith

end MathlibExt.VitaliPorter
