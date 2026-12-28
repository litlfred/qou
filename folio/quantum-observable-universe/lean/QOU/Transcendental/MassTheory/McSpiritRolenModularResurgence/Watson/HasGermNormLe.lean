import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelSlash

/-!
# McSpirit–Rolen, Theorem 1.5: Watson's lemma: `HasGerm.norm_le`

A step of `Watson`.

Archimedean step: T2 HasGerm.norm_le
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- A germ whose first `N` coefficients vanish is `O(uᴺ)`. -/
theorem HasGerm.norm_le {ψ : PowerSeries ℂ} {B : ℂ → ℂ} (h : HasGerm ψ B) {N : ℕ}
    (h0 : ∀ n < N, PowerSeries.coeff n ψ = 0) :
    ∃ r C : ℝ, 0 < r ∧ 0 ≤ C ∧ ∀ u : ℂ, ‖u‖ ≤ r → ‖B u‖ ≤ C * ‖u‖ ^ N := by
  obtain ⟨δ, hδ, hb⟩ := Metric.eventually_nhds_iff_ball.1 h.2
  set r := δ / 2 with hr
  have hr0 : 0 < r := by positivity
  have hs := (hb r (by simp [abs_of_pos hr0]; linarith)).summable.norm
  have hs' : Summable fun n : ℕ => ‖PowerSeries.coeff n ψ‖ * r ^ n := hs.congr fun n => by
    rw [norm_mul, norm_pow, norm_real, Real.norm_of_nonneg hr0.le]
  refine ⟨r, (∑' n, ‖PowerSeries.coeff n ψ‖ * r ^ n) / r ^ N, hr0,
    div_nonneg (tsum_nonneg fun n => by positivity) (by positivity), fun u hu => ?_⟩
  have hu' := hb u (by simp only [Metric.mem_ball, dist_zero_right]; linarith)
  rw [← hu'.tsum_eq, ← tsum_div_const, ← tsum_mul_right]
  refine tsum_of_norm_bounded ((hs'.div_const _).mul_right _).hasSum fun n => ?_
  rcases lt_or_ge n N with hn | hn
  · rw [h0 n hn, zero_mul, norm_zero]; positivity
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
    have hrN : r ^ N ≠ 0 := by positivity
    calc _ = ‖PowerSeries.coeff (N + m) ψ‖ * ‖u‖ ^ m * ‖u‖ ^ N := by
          rw [norm_mul, norm_pow, pow_add]; ring
      _ ≤ ‖PowerSeries.coeff (N + m) ψ‖ * r ^ m * ‖u‖ ^ N := by gcongr
      _ = _ := by rw [pow_add]; field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
