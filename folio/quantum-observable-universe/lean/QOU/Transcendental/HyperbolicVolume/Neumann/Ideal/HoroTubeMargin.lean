import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.HoroTube
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.CoshDist
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SimplexIntegral

/-!
# The hyperbolic distance from a smaller horoball or tube to the complement of a larger one is positive

Archimedean step: T1 horoTube_margin
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume QOU.FluidDynamics QOU.HyperbolicVolume

/-- **The margin** between two horoballs or tubes. -/
theorem horoTube_margin {κ s : ℝ} (hκ : 0 ≤ κ) (hs : 0 ≤ s) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ y y' : H3, dist y y' < δ → liftH y ∈ horoTube (4 * κ) (4 * s) → liftH y' ∈ horoTube κ s := by
  have hm : ∀ {κ s : ℝ} (y : H3), 0 ≤ κ → 0 ≤ s → (liftH y ∈ horoTube κ s ↔ κ * (y.z.re ^ 2 + y.z.im ^ 2) + s < y.t ^ 2) := fun {κ s} y hκ hs => by
    rw [← vol_integral_straightPt.1 y]; exact (isIdealCone_horoTube hκ hs).2 (coordPt y) (coordPt_mem y)
  set c : ℝ := min (1 / 256) (1 / (64 * (κ + 1))) with hc
  have hc0 : 0 < c := by positivity
  have hc1 : c ≤ 1 / 256 := min_le_left _ _
  have hc2 : κ * c ≤ 1 / 64 := by
    have h1 : c ≤ 1 / (64 * (κ + 1)) := min_le_right _ _
    rw [le_div_iff₀ (by positivity)] at h1
    nlinarith
  obtain ⟨δ, hδ, hδ'⟩ := Metric.continuous_iff.1 Real.continuous_cosh 0 c hc0
  refine ⟨δ, hδ, fun y y' hd h => ?_⟩
  rw [hm y (by linarith) (by linarith)] at h
  rw [hm y' hκ hs]
  have hcosh : Real.cosh (dist y y') < 1 + c := by
    have := hδ' (dist y y') (by rwa [dist_zero_right, Real.norm_of_nonneg dist_nonneg])
    rw [Real.cosh_zero, Real.dist_eq] at this
    linarith [(abs_lt.1 this).2]
  have ht := y.pos
  have ht' := y'.pos
  rw [H3.cosh_dist, add_lt_add_iff_left, div_lt_iff₀ (by positivity), ← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.sub_re, Complex.sub_im] at hcosh
  generalize y.t = t at *
  generalize y'.t = t' at *
  generalize y.z.re = a at *
  generalize y.z.im = b at *
  generalize y'.z.re = a' at *
  generalize y'.z.im = b' at *
  have h1 : t' ≤ 2 * t := by
    by_contra hn
    push_neg at hn
    nlinarith [mul_pos ht ht', sq_nonneg (a - a'), sq_nonneg (b - b')]
  have h2 : (a - a') ^ 2 + (b - b') ^ 2 + (t - t') ^ 2 ≤ 4 * c * t ^ 2 := by
    nlinarith [mul_pos hc0 ht]
  have h3 : a' ^ 2 + b' ^ 2 ≤ 2 * (a ^ 2 + b ^ 2) + 2 * ((a - a') ^ 2 + (b - b') ^ 2) := by
    nlinarith [sq_nonneg (2 * a - a'), sq_nonneg (2 * b - b')]
  have h4 : (t - t') ^ 2 ≤ (t / 8) ^ 2 := by nlinarith [sq_nonneg (a - a'), sq_nonneg (b - b'), sq_nonneg t]
  have h5 := abs_le_of_sq_le_sq' h4 (by positivity)
  have h6 : (7 / 8 * t) ^ 2 ≤ t' ^ 2 := pow_le_pow_left₀ (by positivity) (by linarith [h5.2]) 2
  have h7 : κ * ((a - a') ^ 2 + (b - b') ^ 2) ≤ κ * (4 * c * t ^ 2) := mul_le_mul_of_nonneg_left (by linarith [sq_nonneg (t - t')]) hκ
  have h8 : κ * c * t ^ 2 ≤ 1 / 64 * t ^ 2 := mul_le_mul_of_nonneg_right hc2 (sq_nonneg t)
  have h9 := mul_le_mul_of_nonneg_left h3 hκ
  nlinarith [sq_nonneg t, pow_pos ht 2]

end QOU.HyperbolicVolume.Neumann
