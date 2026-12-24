import QOU.Transcendental.MathlibExt.VitaliPorter.EventuallyLePow

/-!
# `VitaliPorter`, step 3 of 4: `tendsto_on_ball`

One archimedean step per module; the overview is in `VitaliPorter.lean`.

Archimedean step: T2 tendsto_on_ball
-/

set_option autoImplicit false

namespace MathlibExt.VitaliPorter

open Filter Topology Metric Set

variable {ι : Type*} {l : Filter ι}

/-- Convergence on the disc of a third of the radius. -/
theorem tendsto_on_ball {F : ι → ℂ → ℂ} {c : ℂ} {R M : ℝ} (hR : 0 < R) (hM : 0 < M)
    (hd : ∀ᶠ i in l, DifferentiableOn ℂ (F i) (ball c R))
    (hb : ∀ᶠ i in l, ∀ z ∈ ball c R, ‖F i z‖ ≤ M)
    (h0 : ∃ᶠ h in 𝓝[≠] c, Tendsto (fun i => F i h) l (𝓝 0)) :
    ∀ z ∈ ball c (R / 3), Tendsto (fun i => F i z) l (𝓝 0) := by
  intro z hz
  rw [mem_ball] at hz
  rw [Metric.tendsto_nhds]
  intro ε hε
  have h1 : 3 / R * dist z c < 1 := by
    rw [div_mul_eq_mul_div, div_lt_one hR]; linarith
  obtain ⟨k, hk⟩ := (((tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) h1).mul_const
    M).eventually (gt_mem_nhds
      (show (0 : ℝ) * M < ε / 2 by rw [zero_mul]; positivity))).exists
  filter_upwards [eventually_le_pow k hR hM hd hb h0 z (by rw [mem_ball]; linarith) (ε / 2)
    (by positivity)] with i hi
  rw [dist_zero_right]; linarith

end MathlibExt.VitaliPorter
