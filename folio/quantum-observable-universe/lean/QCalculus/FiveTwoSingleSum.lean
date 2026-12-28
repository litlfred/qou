import QCalculus.TwistSumRootOfUnity

/-!
# Kashaev's double sum for `5₂` reduces to a single sum

Let `q` be an element of a commutative ring with `q ^ N = 1`, let `p = q⁻¹` and let `n = (q)_{N-1}` (which is `N` at a primitive root of
unity). No element is inverted: `n / (p; p)_k` is `(q)_{N-1-k}` (`poch_reflect`).

* `strange_shift`: `f(x) = Σ_{k<N} (q)_{N-1-k} xᵏ` satisfies `f(p x) = (1 - x) f(x) + x^N`.
* `strange_value`: `n f(p^{l+1}) = (p; p)_l Σ_{N-1-l ≤ j < N} (q)_j`.
* `fiveTwo_single`: `n² q K = Σ_l (q)_l² (p; p)_l Σ_{N-1-l ≤ j < N} (q)_j - n Σ_l (q)_l² Σ_{l < k < N} p^{k(l+1)} (q)_{N-1-k}`, where `K` is
  the coloured Jones sum of `5₂`.

*Proof.* `(q)_{N-1-k} = (q)_{N-2-k} (1 - p^{k+1})`, so `f(x) - f(p x) = x f(x) - x^N`. At `x = 1` the factor `1 - x` vanishes, and the
recursion gives `f(p^{l+1})` as a finite sum. In Kashaev's sum the terms with `k ≤ l` are completed to all `k < N`. ∎

-- Ref: [kashaev1997]
-/

set_option autoImplicit false

namespace QCalculus.Rogers

open Finset QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist

variable {R : Type*} [CommRing R] {q p : R} {N : ℕ}

theorem pow_reflect (hN : q ^ N = 1) (hp : q * p = 1) {a b : ℕ} (h : a + b = N) : q ^ a = p ^ b := by
  have h1 : q ^ b * p ^ b = 1 := by rw [← mul_pow, hp, one_pow]
  have h2 : q ^ a * q ^ b = 1 := by rw [← pow_add, h, hN]
  linear_combination p ^ b * h2 - q ^ a * h1

/-- `(q)_{b+1} = (q)_b (1 - p^{k+1})` for `b + k + 2 = N`. -/
theorem poch_step_reflect (hN : q ^ N = 1) (hp : q * p = 1) {b k : ℕ} (h : b + k + 2 = N) :
    poch q q (b + 1) = poch q q b * (1 - p ^ (k + 1)) := by
  rw [poch_succ, ← pow_succ', pow_reflect hN hp (a := b + 1) (b := k + 1) (by omega)]

/-- **Reflection**: `(p; p)_k (q)_{N-1-k} = (q)_{N-1}`. -/
theorem poch_reflect (hN : q ^ N = 1) (hp : q * p = 1) : ∀ {k b : ℕ}, b + k + 1 = N → poch p p k * poch q q b = poch q q (N - 1)
  | 0, b, h => by simp [poch, show N - 1 = b by omega]
  | k + 1, b, h => by
      rw [← poch_reflect hN hp (k := k) (b := b + 1) (by omega), poch_step_reflect hN hp (k := k) (by omega), poch_succ, ← pow_succ' p k]
      ring

/-- `f(p x) = (1 - x) f(x) + x^N`. -/
theorem strange_shift (hN : q ^ N = 1) (hp : q * p = 1) (h0 : 0 < N) (x : R) :
    ∑ k ∈ range N, poch q q (N - 1 - k) * (p * x) ^ k = (1 - x) * ∑ k ∈ range N, poch q q (N - 1 - k) * x ^ k + x ^ N := by
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  have e : ∑ k ∈ range M, poch q q (M - (k + 1)) * (p * x) ^ (k + 1) =
      ∑ k ∈ range M, poch q q (M - (k + 1)) * x ^ (k + 1) - x * ∑ k ∈ range M, poch q q (M - k) * x ^ k := by
    rw [mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun k hk => ?_
    have hk := mem_range.1 hk
    have h := poch_step_reflect hN hp (b := M - (k + 1)) (k := k) (by omega)
    rw [show M - (k + 1) + 1 = M - k by omega] at h
    rw [h]; ring
  simp only [Nat.add_sub_cancel]
  have h1 := sum_range_succ (fun k => poch q q (M - k) * x ^ k) M
  have h2 := sum_range_succ' (fun k => poch q q (M - k) * x ^ k) M
  rw [sum_range_succ', e]
  simp only [Nat.sub_self, Nat.sub_zero, pow_zero, mul_one] at h1 h2 ⊢
  have h3 : poch q q 0 = 1 := by simp [poch]
  rw [h3] at h1
  linear_combination x * h1 - h2

theorem strange_value (hN : q ^ N = 1) (hp : q * p = 1) : ∀ l < N,
    poch q q (N - 1) * ∑ k ∈ range N, poch q q (N - 1 - k) * (p ^ (l + 1)) ^ k = poch p p l * ∑ s ∈ range (l + 1), poch q q (N - 1 - s)
  | 0, h => by
      have h1 := strange_shift hN hp h 1
      simp only [mul_one, sub_self, zero_mul, zero_add, one_pow, pow_one] at h1 ⊢
      rw [h1]; simp [poch]
  | l + 1, h => by
      have h1 := strange_shift hN hp (by omega) (p ^ (l + 1))
      have hpN : p ^ N = 1 := by have := pow_reflect hN hp (a := 0) (b := N) (by omega); simpa using this.symm
      rw [← pow_succ', ← pow_mul, mul_comm (l + 1) N, pow_mul, hpN, one_pow] at h1
      rw [h1, sum_range_succ, mul_add, mul_add, poch_reflect hN hp (k := l + 1) (by omega), poch_succ, ← pow_succ' p l]
      linear_combination (1 - p ^ (l + 1)) * strange_value hN hp l (by omega)

/-- `n (-1)ᵏ q^{k(k+1)/2} (q^{k+1})_{l-k} = (q)_l (q)_{N-1-k}`. -/
theorem quotient_mul (hN : q ^ N = 1) (hp : q * p = 1) {k d b : ℕ} (h : b + k + 1 = N) :
    poch q q (N - 1) * ((-1) ^ k * q ^ (k + 1).choose 2 * poch q (q ^ (k + 1)) d) = poch q q (k + d) * poch q q b := by
  have e := poch_inv_mul hp k
  have s : (-1 : R) ^ k * (-1) ^ k = 1 := by rw [← mul_pow]; simp
  rw [← poch_reflect hN hp h, poch_add, ← pow_succ']
  linear_combination poch q q b * (-1) ^ k * poch q (q ^ (k + 1)) d * e + poch q q b * poch q (q ^ (k + 1)) d * poch q q k * s

/-- **Kashaev's double sum for `5₂` as a single sum and a remainder.** -/
theorem fiveTwo_single (hr : ∀ j, 0 < j → j < N → IsLeftRegular (1 - q ^ j)) (hN : q ^ N = 1) (hp : q * p = 1) (h0 : 0 < N) :
    poch q q (N - 1) ^ 2 * (q * ∑ i ∈ range N, q ^ i * poch q q i ^ 2 * ∑ j ∈ range (i + 1), q ^ (j ^ 2 + j) * gaussBinom q i j) =
      ∑ l ∈ range N, poch q q l ^ 2 * (poch p p l * ∑ s ∈ range (l + 1), poch q q (N - 1 - s)) -
        poch q q (N - 1) * ∑ l ∈ range N, poch q q l ^ 2 * ∑ k ∈ Ico (l + 1) N, p ^ (k * (l + 1)) * poch q q (N - 1 - k) := by
  rw [fiveTwo_sum hN hr h0 hp, mul_sum, mul_sum, ← sum_sub_distrib]
  refine sum_congr rfl fun l hl => ?_
  have hl := mem_range.1 hl
  rw [← strange_value hN hp l hl, ← sum_range_add_sum_Ico _ (show l + 1 ≤ N by omega)]
  have e : poch q q (N - 1) * ∑ k ∈ range (l + 1), p ^ (k * (l + 1)) * ((-1) ^ k * q ^ (k + 1).choose 2 * poch q (q ^ (k + 1)) (l - k)) =
      poch q q l * ∑ k ∈ range (l + 1), poch q q (N - 1 - k) * (p ^ (l + 1)) ^ k := by
    rw [mul_sum, mul_sum]
    refine sum_congr rfl fun k hk => ?_
    have hk := mem_range.1 hk
    have := quotient_mul hN hp (k := k) (d := l - k) (b := N - 1 - k) (by omega)
    rw [Nat.add_sub_cancel' (by omega)] at this
    rw [← pow_mul, mul_comm (l + 1) k]
    linear_combination p ^ (k * (l + 1)) * this
  have e2 : ∑ k ∈ Ico (l + 1) N, p ^ (k * (l + 1)) * poch q q (N - 1 - k) = ∑ k ∈ Ico (l + 1) N, poch q q (N - 1 - k) * (p ^ (l + 1)) ^ k :=
    sum_congr rfl fun k _ => by rw [← pow_mul, mul_comm (l + 1) k, mul_comm]
  rw [e2]
  linear_combination poch q q (N - 1) * poch q q l * e

end QCalculus.Rogers
