import QOU.Transcendental.HyperbolicVolume.Cusped.LiftBHypVec
import Mathlib.Topology.Algebra.Order.LiminfLimsup

/-!
# Horoballs near an ideal point

Let `b ∈ ℂ`. If the point `(b, s)` is within `C` of a horoball, and the point `(0, 1)` is at depth at most `r` in
it, then the centre of the horoball is close to `b`, for small `s`.

**Why.** Let `ζ` be the centre and `κ` the scale of the horoball. The conditions say that
`κ (|ζ - b|² + s²) / s` is bounded above and `κ (|ζ|² + 1)` below, so `|ζ - b|² ≤ M s (|ζ|² + 1)`.

Archimedean step: T3 eventually_near
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics Filter Topology

/-- **The centre of the horoball is close to `b`.** -/
theorem eventually_near (b : ℂ) {ε : ℝ} (hε : 0 < ε) (C r : ℝ) : ∀ᶠ s : ℝ in 𝓝[>] 0,
    ∀ (hs : 0 < s) (κ : ℝ) (b' : Option ℂ), 0 < κ → horo (κ • liftB b') ⟨b, s, hs⟩ ≤ C →
      -r ≤ horo (κ • liftB b') ⟨0, 1, one_pos⟩ → ∃ ζ, b' = some ζ ∧ ‖ζ - b‖ < ε := by
  set M := Real.exp C * Real.exp r
  have hM : 0 < M := by positivity
  have hB : 0 < 2 * ‖b‖ ^ 2 + 1 := by positivity
  have hlim : Tendsto (fun s : ℝ => M * s) (𝓝[>] 0) (𝓝 0) := by
    have : Tendsto (fun s : ℝ => M * s) (𝓝 0) (𝓝 (M * 0)) := (continuous_const.mul continuous_id).tendsto 0
    rw [mul_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  filter_upwards [hlim.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 4 by norm_num)),
    hlim.eventually (gt_mem_nhds (show 0 < ε ^ 2 / (2 * (2 * ‖b‖ ^ 2 + 1)) by positivity))]
    with s h1 h2 hs κ b' hκ hC hr
  rw [horo, Bf_smul_left, mul_left_comm, two_mul_Bf_liftB] at hC hr
  cases b' with
  | none =>
    simp only [div_one, mul_one] at hC hr
    have hC' := (Real.log_le_iff_le_exp (by positivity)).1 hC
    have hr' := (Real.le_log_iff_exp_le hκ).1 hr
    exfalso
    rw [mul_one_div, div_le_iff₀ hs] at hC'
    have h3 : 1 ≤ Real.exp r * κ := by
      have := mul_le_mul_of_nonneg_left hr' (Real.exp_pos r).le
      rwa [← Real.exp_add, add_neg_cancel, Real.exp_zero] at this
    have := mul_le_mul_of_nonneg_left hC' (Real.exp_pos r).le
    have e : M * s = Real.exp r * (Real.exp C * s) := by simp only [M]; ring
    linarith
  | some ζ =>
    refine ⟨ζ, rfl, ?_⟩
    simp only [sub_zero, one_pow, div_one] at hC hr
    have hC' := (Real.log_le_iff_le_exp (by positivity)).1 hC
    have hr' := (Real.le_log_iff_exp_le (by positivity)).1 hr
    rw [mul_div_assoc', div_le_iff₀ hs] at hC'
    have h3 : 1 ≤ Real.exp r * (κ * (‖ζ‖ ^ 2 + 1)) := by
      have := mul_le_mul_of_nonneg_left hr' (Real.exp_pos r).le
      rwa [← Real.exp_add, add_neg_cancel, Real.exp_zero] at this
    set x := ‖ζ - b‖ ^ 2 with hx
    have hx0 : 0 ≤ x := by positivity
    have h4 : κ * x ≤ κ * (M * s * (‖ζ‖ ^ 2 + 1)) := by
      calc κ * x ≤ Real.exp C * s := by nlinarith [mul_pos hκ (pow_pos hs 2)]
        _ ≤ Real.exp C * s * (Real.exp r * (κ * (‖ζ‖ ^ 2 + 1))) :=
          le_mul_of_one_le_right (by positivity) h3
        _ = _ := by simp only [M]; ring
    have h5 := le_of_mul_le_mul_left h4 hκ
    have h6 : ‖ζ‖ ^ 2 ≤ 2 * x + 2 * ‖b‖ ^ 2 := by
      have : ‖ζ‖ ≤ ‖ζ - b‖ + ‖b‖ := by simpa using norm_add_le (ζ - b) b
      nlinarith [norm_nonneg ζ, sq_nonneg (‖ζ - b‖ - ‖b‖)]
    have hs' : 0 < M * s := by positivity
    have h7 : x ≤ 2 * (M * s) * (2 * ‖b‖ ^ 2 + 1) := by nlinarith
    rw [lt_div_iff₀ (by positivity)] at h2
    exact lt_of_pow_lt_pow_left₀ 2 hε.le (by nlinarith)

end QOU.HyperbolicVolume
