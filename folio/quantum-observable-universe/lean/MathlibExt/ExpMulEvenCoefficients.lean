import Mathlib.RingTheory.PowerSeries.WellKnown

/-!
# Even products with the exponential series

If the odd coefficients of `c(x) eˣ` vanish below degree `n`, then `c` is the product of an even series and `e⁻ˣ` below degree `n`
(`coeff_eq_sum_even_of_exp_mul`).
-/

set_option autoImplicit false

namespace MathlibExt

/-- **Even coefficients of `c(x) eˣ`.** -/
theorem coeff_eq_sum_even_of_exp_mul {K : Type*} [CommRing K] [Algebra ℚ K] {c : ℕ → K} {n : ℕ}
    (h : ∀ k < n, Odd k → ∑ r ∈ Finset.range (k + 1), c r * algebraMap ℚ K (1 / ((k - r).factorial : ℚ)) = 0) :
    ∀ r < n, c r = ∑ i ∈ (Finset.range (r + 1)).filter Even,
      (∑ s ∈ Finset.range (i + 1), c s * algebraMap ℚ K (1 / ((i - s).factorial : ℚ))) *
        algebraMap ℚ K ((-1) ^ (r - i) / ((r - i).factorial : ℚ)) := by
  intro r hr
  have h1 : PowerSeries.mk c = PowerSeries.mk c * PowerSeries.exp K * PowerSeries.evalNegHom (PowerSeries.exp K) := by
    rw [mul_assoc, PowerSeries.exp_mul_exp_neg_eq_one, mul_one]
  have h2 := congrArg (PowerSeries.coeff r) h1
  rw [PowerSeries.coeff_mk, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at h2
  rw [h2, Finset.sum_filter]
  refine Finset.sum_congr rfl fun i hi => ?_
  have h3 : PowerSeries.coeff i (PowerSeries.mk c * PowerSeries.exp K) =
      ∑ s ∈ Finset.range (i + 1), c s * algebraMap ℚ K (1 / ((i - s).factorial : ℚ)) := by
    rw [PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    simp [PowerSeries.coeff_exp]
  have h4 : PowerSeries.coeff (r - i) (PowerSeries.evalNegHom (PowerSeries.exp K)) =
      algebraMap ℚ K ((-1) ^ (r - i) / ((r - i).factorial : ℚ)) := by
    rw [PowerSeries.evalNegHom, PowerSeries.coeff_rescale, PowerSeries.coeff_exp, div_eq_mul_inv ((-1 : ℚ) ^ (r - i)), map_mul, map_pow, map_neg, map_one, one_div]
  dsimp only
  rw [h3, h4]
  split_ifs with he
  · rfl
  · rw [h i (by have := Finset.mem_range.1 hi; omega) (Nat.not_even_iff_odd.1 he), zero_mul]

/-- `∑_{r ≤ k} (-1)^r / (r! (k-r)!) = 0` for `k > 0`. -/
theorem sum_neg_one_pow_div_factorial {k : ℕ} (hk : 0 < k) :
    ∑ r ∈ Finset.range (k + 1), ((-1) ^ r / (r.factorial : ℚ)) * (1 / ((k - r).factorial : ℚ)) = 0 := by
  have h := congrArg (PowerSeries.coeff k) (PowerSeries.exp_mul_exp_neg_eq_one (A := ℚ))
  rw [mul_comm, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, PowerSeries.coeff_one, if_neg hk.ne'] at h
  rw [← h]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [PowerSeries.evalNegHom, PowerSeries.coeff_rescale, PowerSeries.coeff_exp, div_eq_mul_inv]

end MathlibExt
