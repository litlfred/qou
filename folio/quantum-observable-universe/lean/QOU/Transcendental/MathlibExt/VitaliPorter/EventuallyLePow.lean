import QOU.Transcendental.MathlibExt.VitaliPorter.TendstoCenter

/-!
# `VitaliPorter`, step 2 of 4: `eventually_le_pow`

One archimedean step per module; the overview is in `VitaliPorter.lean`.

Archimedean step: T2 eventually_le_pow
-/

set_option autoImplicit false

namespace MathlibExt.VitaliPorter

open Filter Topology Metric Set

variable {ι : Type*} {l : Filter ι}

/-- Iterating: up to an error tending to 0, `F i` is of size `(3|z − c|/R)^k M`. -/
theorem eventually_le_pow (k : ℕ) : ∀ {F : ι → ℂ → ℂ} {c : ℂ} {R M : ℝ}, 0 < R → 0 < M →
    (∀ᶠ i in l, DifferentiableOn ℂ (F i) (ball c R)) →
    (∀ᶠ i in l, ∀ z ∈ ball c R, ‖F i z‖ ≤ M) →
    (∃ᶠ h in 𝓝[≠] c, Tendsto (fun i => F i h) l (𝓝 0)) →
    ∀ z ∈ ball c R, ∀ ε > 0, ∀ᶠ i in l, ‖F i z‖ ≤ (3 / R * dist z c) ^ k * M + ε := by
  induction k with
  | zero =>
    intro F c R M hR hM hd hb h0 z hz ε hε
    filter_upwards [hb] with i hb
    have := hb z hz
    rw [pow_zero, one_mul]; linarith
  | succ k ih =>
    intro F c R M hR hM hd hb h0 z hz ε hε
    have hc := tendsto_center hR hM hd hb h0
    have hz' : 0 < dist z c + 1 := by positivity
    have hstep := ih (F := fun i => dslope (F i) c) (c := c) (R := R) (M := 3 * M / R) hR
      (by positivity) ?_ ?_ ?_ z hz (ε / 2 / (dist z c + 1)) (by positivity)
    · filter_upwards [hstep, (Metric.tendsto_nhds.mp hc) (ε / 2) (by positivity)] with i h1 h2
      have h3 : F i z = F i c + (z - c) * dslope (F i) c z := by
        have := sub_smul_dslope (F i) c z
        rw [smul_eq_mul] at this
        rw [this]; ring
      rw [dist_zero_right] at h2
      have h4 : dist z c * (ε / 2 / (dist z c + 1)) ≤ ε / 2 := by
        rw [mul_div_assoc', div_le_iff₀ hz']; nlinarith
      calc ‖F i z‖ ≤ ‖F i c‖ + dist z c * ‖dslope (F i) c z‖ := by
            rw [h3, dist_eq_norm, ← norm_mul]; exact norm_add_le _ _
        _ ≤ ε / 2 + dist z c * ((3 / R * dist z c) ^ k * (3 * M / R) +
              ε / 2 / (dist z c + 1)) := by gcongr
        _ = ε / 2 + dist z c * (ε / 2 / (dist z c + 1)) + (3 / R * dist z c) ^ (k + 1) * M := by
            ring
        _ ≤ _ := by linarith
    · filter_upwards [hd] with i hd
      exact (Complex.differentiableOn_dslope (ball_mem_nhds c hR)).mpr hd
    · filter_upwards [hd, hb] with i hd hb w hw
      refine Complex.norm_dslope_le_div_of_mapsTo_ball hd (fun z hz => ?_) hw
      rw [Metric.mem_closedBall, dist_eq_norm]
      have := norm_sub_le (F i z) (F i c)
      have := hb z hz
      have := hb c (mem_ball_self hR)
      linarith
    · refine (h0.and_eventually self_mem_nhdsWithin).mono fun h hh => ?_
      have hne : h ≠ c := hh.2
      have := (hh.1.sub hc).const_mul (h - c)⁻¹
      rw [sub_zero, mul_zero] at this
      refine this.congr fun i => ?_
      simp only [dslope_of_ne _ hne, slope_def_field, div_eq_inv_mul]

end MathlibExt.VitaliPorter
