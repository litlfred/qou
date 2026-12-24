import QOU.Transcendental.MathlibExt.ConvergentSeries.SummableEv
import QOU.Core.CutLimit

/-!
# The value of a convergent power series as a located cut

`ev_convergesTo`: the value at `κ` is the point of the located cut of the partial sums, with the rate `(|κ|/r)^N · Σ |p_n| rⁿ`.

Archimedean step: T3 `ev_convergesTo`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

/-- The value is the point of the located cut of the partial sums, with the rate `(|κ|/r)^N · Σ |p_n| rⁿ`. -/
theorem ev_convergesTo {r : ℝ} (h0 : 0 < r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) (p : Conv r h0.le) (φ : ℂ →ₗ[ℝ] ℝ) (hφ : ∀ z, |φ z| ≤ ‖z‖) :
    (∀ N, |φ (∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n) - φ (ev h0.le hκ p)| ≤ (∑' n, ‖coeff n p.1‖ * r ^ n) * (‖κ‖ / r) ^ N) ∧
      QOU.Core.CutLimit.ConvergesTo (fun N => φ (∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n)) (φ (ev h0.le hκ p)) := by
  have hs := summable_ev p hκ
  have hle : ∀ N, |φ (∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n) - φ (ev h0.le hκ p)| ≤ ‖∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n - ev h0.le hκ p‖ :=
    fun N => by rw [← map_sub]; exact hφ _
  refine ⟨fun N => (hle N).trans ?_, QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_⟩
  · have h1 : ∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n - ev h0.le hκ p = -∑' n, coeff (n + N) p.1 * κ ^ (n + N) := by
      rw [show ev h0.le hκ p = ∑' n, coeff n p.1 * κ ^ n from rfl, ← hs.of_norm.sum_add_tsum_nat_add N]; ring
    have h2 : ∀ n, ‖coeff (n + N) p.1 * κ ^ (n + N)‖ ≤ ‖coeff (n + N) p.1‖ * r ^ (n + N) * (‖κ‖ / r) ^ N := fun n => by
      rw [norm_mul, norm_pow, mul_assoc, pow_add ‖κ‖, pow_add r, mul_assoc, ← mul_pow, mul_div_cancel₀ _ h0.ne']
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hκ n) (by positivity)) (norm_nonneg _)
    have h3 : Summable fun n => ‖coeff (n + N) p.1‖ * r ^ (n + N) := (summable_nat_add_iff N).2 p.2
    rw [h1, norm_neg]
    refine (tsum_of_norm_bounded (h3.mul_right _).hasSum h2).trans ?_
    rw [tsum_mul_right]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    rw [← p.2.sum_add_tsum_nat_add N]
    exact le_add_of_nonneg_left (Finset.sum_nonneg fun _ _ => by positivity)
  · obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hs.of_norm.hasSum.tendsto_sum_nat ε hε
    exact ⟨N, fun n hn => (hle n).trans_lt (by rw [← dist_eq_norm]; exact hN n hn)⟩

end ConvergentSeries
