import QOU.Transcendental.MathlibExt.LogQPochhammer

/-!
# The symmetric `q`-dilogarithm is the logarithm of a product

Let `q` be complex with `|q| > 1`, let `|z| < |q|`, and write `[n]_q = (qⁿ - q⁻ⁿ)/(q - q⁻¹)`,
`Φ_q(z) = Π_{k ≥ 1} (1 - q⁻ᵏ z)⁻¹`. Then

* `Li₂^q(z) = Σ_{n ≥ 1} zⁿ / (n [n]_q) = (q - q⁻¹) Σ_{k ≥ 0} -log(1 - q^{-(2k+1)} z)`;
* `exp(Li₂^q(z) / (q - q⁻¹)) = Π_{k ≥ 0} (1 - q^{-(2k+1)} z)⁻¹`, which is `Φ_{q²}(q z)`;
* `exp(Σ_{n ≥ 1} zⁿ / (n (qⁿ - 1))) = Φ_q(z)`;
* for `|z| < 1`, the mean of the last series and of the same series with `q⁻¹` in place of `q` is
  `½ log(1 - z)`. So this mean is not `Li₂^q(z)`.

Archimedean step: T2 li2q_log_product

**Why.** The first three are `hasSum_neg_log_one_sub_mul_pow` with `w = z q⁻¹` and `r = q⁻²`, or
`r = q⁻¹`. For the mean, `1/(qⁿ - 1) + 1/(q⁻ⁿ - 1) = -1`.

LaTeX label: `prop:symmetric-dilogarithm-log-product`
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Li2qLogProduct

open Complex MathlibExt.LogQPochhammer

/-- **`Li₂^q(z) = (q - q⁻¹) log Φ_{q²}(q z)`**: the series converges, equals the sum of logarithms, and
its exponential is the product; the series of `log Φ_q(z)`; and the mean of `log Φ_q`, `log Φ_{q⁻¹}`. -/
theorem li2q_log_product {q z : ℂ} (hq : 1 < ‖q‖) (hz : ‖z‖ < ‖q‖) :
    (Summable fun n : ℕ => z ^ (n + 1) / ((n + 1) * ((q ^ (n + 1) - q⁻¹ ^ (n + 1)) / (q - q⁻¹)))) ∧
    HasSum (fun k : ℕ => (q - q⁻¹) * -log (1 - z * q⁻¹ ^ (2 * k + 1)))
      (∑' n : ℕ, z ^ (n + 1) / ((n + 1) * ((q ^ (n + 1) - q⁻¹ ^ (n + 1)) / (q - q⁻¹)))) ∧
    HasProd (fun k : ℕ => (1 - z * q⁻¹ ^ (2 * k + 1))⁻¹)
      (exp ((∑' n : ℕ, z ^ (n + 1) / ((n + 1) * ((q ^ (n + 1) - q⁻¹ ^ (n + 1)) / (q - q⁻¹)))) /
        (q - q⁻¹))) ∧
    (Summable fun n : ℕ => z ^ (n + 1) / ((n + 1) * (q ^ (n + 1) - 1))) ∧
    HasProd (fun k : ℕ => (1 - z * q⁻¹ ^ (k + 1))⁻¹)
      (exp (∑' n : ℕ, z ^ (n + 1) / ((n + 1) * (q ^ (n + 1) - 1)))) ∧
    (‖z‖ < 1 → HasSum (fun n : ℕ => (z ^ (n + 1) / ((n + 1) * (q ^ (n + 1) - 1)) +
        z ^ (n + 1) / ((n + 1) * (q⁻¹ ^ (n + 1) - 1))) / 2) (log (1 - z) / 2)) := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  obtain ⟨p, hp⟩ : ∃ p, p = q⁻¹ := ⟨_, rfl⟩
  simp only [← hp]
  have hqp : q * p = 1 := hp ▸ mul_inv_cancel₀ hq0
  have hpn : ‖p‖ < 1 := by rw [hp, norm_inv]; exact inv_lt_one_of_one_lt₀ hq
  have hzp : ‖z * p‖ < 1 := by
    rw [hp, norm_mul, norm_inv, ← div_eq_mul_inv, div_lt_one (one_pos.trans hq)]; exact hz
  have hp2 : ‖p ^ 2‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hpn two_ne_zero
  have hpp : ∀ n : ℕ, q ^ (n + 1) * p ^ (n + 1) = 1 := fun n => by rw [← mul_pow, hqp, one_pow]
  have hpi : ∀ n : ℕ, (q ^ (n + 1))⁻¹ = p ^ (n + 1) := fun n => by rw [hp, inv_pow]
  have hh : q - p ≠ 0 := fun h => by rw [← sub_eq_zero.1 h] at hpn; exact lt_asymm hq hpn
  -- the two series, in the form of the logarithm of a product
  have h1 : (fun n : ℕ => z ^ (n + 1) / ((n + 1) * ((q ^ (n + 1) - p ^ (n + 1)) / (q - p)))) =
      fun n : ℕ => (q - p) * ((z * p) ^ (n + 1) / ((n + 1) * (1 - (p ^ 2) ^ (n + 1)))) := by
    funext n
    have e : q ^ (n + 1) - p ^ (n + 1) = q ^ (n + 1) * (1 - (p ^ 2) ^ (n + 1)) := by
      rw [← pow_mul, two_mul, pow_add]; linear_combination p ^ (n + 1) * hpp n
    rw [e, mul_pow, ← hpi n]
    simp only [div_eq_mul_inv, mul_inv, inv_inv]; ring
  have h2 : (fun n : ℕ => z ^ (n + 1) / ((n + 1) * (q ^ (n + 1) - 1))) =
      fun n : ℕ => (z * p) ^ (n + 1) / ((n + 1) * (1 - p ^ (n + 1))) := by
    funext n
    have e : q ^ (n + 1) - 1 = q ^ (n + 1) * (1 - p ^ (n + 1)) := by linear_combination hpp n
    rw [e, mul_pow, ← hpi n]
    simp only [div_eq_mul_inv, mul_inv]; ring
  have hodd : ∀ k : ℕ, z * p ^ (2 * k + 1) = z * p * (p ^ 2) ^ k := fun k => by
    rw [pow_succ, pow_mul]; ring
  have hsucc : ∀ k : ℕ, z * p ^ (k + 1) = z * p * p ^ k := fun k => by rw [pow_succ]; ring
  obtain ⟨s1, s2, s3⟩ := hasSum_neg_log_one_sub_mul_pow hzp hp2
  obtain ⟨t1, -, t3⟩ := hasSum_neg_log_one_sub_mul_pow hzp hpn
  refine ⟨h1 ▸ s1.mul_left _, ?_, ?_, h2 ▸ t1, ?_, fun hz1 => ?_⟩
  · rw [h1, tsum_mul_left]; simp only [hodd]; exact s2.mul_left _
  · rw [h1, tsum_mul_left, mul_div_cancel_left₀ _ hh]; simp only [hodd]; exact s3
  · rw [h2]; simp only [hsucc]; exact t3
  · have h := (hasSum_nat_add_iff' 1).2 (hasSum_taylorSeries_neg_log hz1)
    have h := h.mul_left (-(1 / 2 : ℂ))
    convert h using 1
    · funext n
      have hne : q ^ (n + 1) - 1 ≠ 0 := sub_ne_zero.2 fun h0 => by
        have h3 := one_lt_pow₀ hq (Nat.succ_ne_zero n)
        rw [← norm_pow, h0, norm_one] at h3
        exact lt_irrefl _ h3
      have e : (q ^ (n + 1) - 1)⁻¹ + (p ^ (n + 1) - 1)⁻¹ = -1 := by
        have h2 : p ^ (n + 1) - 1 = -(p ^ (n + 1) * (q ^ (n + 1) - 1)) := by
          linear_combination hpp n
        have h4 : (p ^ (n + 1))⁻¹ = q ^ (n + 1) := by rw [← hpi n, inv_inv]
        rw [h2, inv_neg, mul_inv, h4, ← sub_eq_add_neg, ← one_sub_mul, ← neg_sub, neg_mul,
          mul_inv_cancel₀ hne]
      calc _ = z ^ (n + 1) / ((n : ℂ) + 1) * ((q ^ (n + 1) - 1)⁻¹ + (p ^ (n + 1) - 1)⁻¹) / 2 := by
            simp only [div_eq_mul_inv, mul_inv]; ring
        _ = _ := by rw [e]; push_cast; ring
    · simp; ring

end QOU.Transcendental.MassTheory.Li2qLogProduct
