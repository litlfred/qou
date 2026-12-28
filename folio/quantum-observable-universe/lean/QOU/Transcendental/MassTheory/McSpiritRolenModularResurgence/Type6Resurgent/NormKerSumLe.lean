import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent.KerSumSplit

/-!
# McSpirit–Rolen, Corollary 1.6 (c): `norm_kerSum_le`

A step of `Type6Resurgent`.

Archimedean step: T2 norm_kerSum_le
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem norm_kerSum_le {N : ℕ} (hN : 1 ≤ N) {θ : ℝ} (hθ : Real.cos θ ≠ 0) : ∃ C : ℝ, ∀ t : ℝ,
    0 < t → ‖kerSum dd aa (dk N) (t * exp (θ * I))‖ ≤ C * t ^ N := by
  have h2 : (ee θ).im ≠ 0 := by rw [ee_im]; exact neg_ne_zero.2 hθ
  have hs := summable_pow_mono hN hdd
  have hpi := Real.pi_pos
  have ha : ‖aa‖ = 2 * π := by
    rw [aa, norm_mul, norm_I, one_mul, norm_real, Real.norm_of_nonneg (by positivity)]
  refine ⟨2 / |(ee θ).im| / (2 * π) ^ (N + 1) * ∑' m : ℕ, ‖dd m‖ / (m : ℝ) ^ (N + 1),
    fun t ht => ?_⟩
  refine tsum_of_norm_bounded ((hs.hasSum.mul_left (2 / |(ee θ).im| / (2 * π) ^ (N + 1))).mul_right
    (t ^ N)) fun m => ?_
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp [dd]
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have h3 : 0 < |(ee θ).im| := abs_pos.2 h2
  rw [ray_div θ t hm, norm_mul, norm_div, norm_mul, ha, norm_natCast]
  calc _ ≤ ‖dd m‖ / (2 * π * m) * (2 / |(ee θ).im| * (t / (2 * π * m)) ^ N) := by
        gcongr; exact norm_dk_le (norm_ee θ) h2 N (by positivity)
    _ = _ := by rw [div_pow, mul_pow, pow_succ (m : ℝ), pow_succ (2 * π)]; field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
