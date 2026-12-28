import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelDisc.QuotDifferentiableOn

/-!
# McSpirit–Rolen, Theorem 1.5: functions holomorphic near a Borel disc: `circleIntegral_taylor`

A step of `BorelDisc`.

Archimedean step: T2 circleIntegral_taylor
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- Cauchy's formula for the Taylor coefficients on a circle around `0`, not centred at `0`. -/
theorem circleIntegral_taylor {H : ℂ → ℂ} {c : ℂ} {R : ℝ} (hR : ‖c‖ < R)
    (hH : DifferentiableOn ℂ H (Metric.closedBall c R)) (n : ℕ) :
    ∀ k : ℕ, (∮ z in C(c, R), quot H k z * (z ^ (n + 1))⁻¹) = 2 * π * I * quot H (k + n) 0 := by
  have hR0 : 0 < R := (norm_nonneg c).trans_lt hR
  have h0 : (0 : ℂ) ∈ Metric.ball c R := by simpa [dist_eq_norm] using hR
  have hU : Metric.closedBall c R ∈ 𝓝 (0 : ℂ) :=
    mem_of_superset (Metric.isOpen_ball.mem_nhds h0) Metric.ball_subset_closedBall
  have hne : ∀ z ∈ Metric.sphere c R, z ≠ 0 := by
    rintro z hz rfl
    rw [Metric.mem_sphere] at hz; rw [Metric.mem_ball] at h0; exact absurd hz h0.ne
  have hci : ∀ (g : ℂ → ℂ) (m : ℕ), ContinuousOn g (Metric.closedBall c R) →
      CircleIntegrable (fun z => g z * (z ^ m)⁻¹) c R := fun g m hg => by
    refine ContinuousOn.circleIntegrable hR0.le ((hg.mono Metric.sphere_subset_closedBall).mul
      fun z hz => ?_)
    exact ((continuousAt_id.pow m).inv₀ (pow_ne_zero m (hne z hz))).continuousWithinAt
  have hq := fun k => quot_differentiableOn hU hH k
  induction n with
  | zero =>
    intro k
    have h := circleIntegral_sub_inv_smul_of_differentiable_on_off_countable countable_empty h0
      (hq k).continuousOn fun z hz =>
        ((hq k) z (Metric.ball_subset_closedBall hz.1)).differentiableAt
        (mem_of_superset (Metric.isOpen_ball.mem_nhds hz.1) Metric.ball_subset_closedBall)
    simp only [sub_zero, smul_eq_mul] at h
    rw [add_zero, ← h]
    exact circleIntegral.integral_congr hR0.le fun z _ => by simp only [zero_add, pow_one]; ring
  | succ n ih =>
    intro k
    have e : ∀ z ∈ Metric.sphere c R, quot H k z * (z ^ (n + 1 + 1))⁻¹ =
        quot H k 0 * (z ^ (n + 1 + 1))⁻¹ + quot H (k + 1) z * (z ^ (n + 1))⁻¹ := fun z hz => by
      have hz0 := hne z hz
      have h1 : quot H k z = quot H k 0 + z * quot H (k + 1) z := by
        have := sub_smul_dslope (quot H k) 0 z
        rw [sub_zero, smul_eq_mul] at this
        rw [quot, this]; ring
      rw [h1, pow_succ z (n + 1)]; field_simp
    rw [circleIntegral.integral_congr hR0.le e, circleIntegral.integral_add
      (hci (fun _ => quot H k 0) _ continuousOn_const) (hci _ _ (hq (k + 1)).continuousOn),
      ih (k + 1), circleIntegral.integral_const_mul]
    have h2 := circleIntegral.integral_sub_zpow_of_ne (n := -((n + 1 + 1 : ℕ) : ℤ)) (by omega) c 0 R
    simp only [sub_zero, zpow_neg, zpow_natCast] at h2
    rw [h2, mul_zero, zero_add, show k + 1 + n = k + (n + 1) by omega]

end QOU.MassTheory.McSpiritRolenModularResurgence
