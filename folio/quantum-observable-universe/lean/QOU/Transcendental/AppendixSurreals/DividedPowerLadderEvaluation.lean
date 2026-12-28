import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QCalculus.DividedPowerLadders
import QOU.Transcendental.MassTheory.MTower.MassStatesDownstreamReal

/-!
# Evaluation by ladders: the logarithm and the colour-weight tail

The algebra is in `QCalculus.DividedPowerLadders`, over every commutative ring. This file adds the two analytic facts of the page:
the power series of `-∑ log(1 - pᵏ z)`, and the closed form of the tail of the colour-weight series.

Archimedean step: T1 divided_power_ladder_every_item (the power series of the logarithm and the sum of a convergent series).
-/

namespace QOU.Transcendental.AppendixSurreals.DividedPowerLadderEvaluation

open Finset QCalculus.DividedPowerLadders QOU.MTower.MassStatesDownstream QOU.MTower.SuqStates

/-- **Every item of the page.** The first four items hold over every commutative ring `R`.

1. If `c₀ = 1` and `(1 - pⁿ⁺¹) cₙ₊₁ = p cₙ`, then `(1 - pz) ∑_{n≤N} cₙ zⁿ - ∑_{n≤N} cₙ (pz)ⁿ = -p c_N zᴺ⁺¹` and `(p;p)_N c_N = pᴺ`, so that
   the sum is `∑_{n≤N} (pz)ⁿ / (p;p)ₙ`. Its product with `(p;p)_N` is the last term of a recurrence without division.
2. If `(n+1) ℓₙ = ∑_{k=1}^N p^{k(n+1)}`, then `(n+1)(1 - pⁿ⁺¹) ℓₙ = pⁿ⁺¹ (1 - p^{N(n+1)})`, and the partial sums of `∑ ℓₙ zⁿ⁺¹` have such a
   recurrence too.
3. If `g₀ = 1` and `(1 - qⁿ⁺¹)² gₙ₊₁ = -qⁿ⁺¹ gₙ`, then `(q;q)_N² g_N = (-1)ᴺ q^{N(N+1)/2}`, and the partial sums times `(q;q)_N²` have
   such a recurrence.
4. Let `[0] = 0`, `[1] = 1`, `[m+2] = [2][m+1] - [m]` with `[2] = q + q⁻¹` invertible with inverse `w`, and let `A₀ = 0`, `A₁ = 1`,
   `Aⱼ₊₂ = (q² + 1) Aⱼ₊₁ - q² Aⱼ`. Then `(q²+1)ʲ [j+1] wʲ = Aⱼ₊₁`, and
   `q² (q²+1)ᴺ ∑_{j<N} [j+1] wʲ = (q²+1)² ((q²+1)ᴺ - A_{N+1}) + (q²+1) q² A_N`.
5. For real `p, z` with `|pᵏ z| < 1` for `1 ≤ k ≤ N` and `pⁿ ≠ 1` for `n ≥ 1`, the series
   `∑_{n≥1} pⁿ (1 - p^{Nn}) zⁿ / (n (1 - pⁿ))` converges to `-∑_{k=1}^N log(1 - pᵏ z)`.
6. For real `q > 1` the tail `∑_{j≥N} [j+1] / [2]ʲ` converges to `[2]² ([N+1] / [2]ᴺ - [N] / [2]ᴺ⁺¹)`. -/
theorem divided_power_ladder_every_item :
    (∀ {R : Type*} [CommRing R] (p z : R) (c : ℕ → R), c 0 = 1 → (∀ n, (1 - p ^ (n + 1)) * c (n + 1) = p * c n) → ∀ N : ℕ,
      (1 - p * z) * ∑ n ∈ range (N + 1), c n * z ^ n - ∑ n ∈ range (N + 1), c n * (p * z) ^ n = -p * c N * z ^ (N + 1) ∧
      (∏ k ∈ range N, (1 - p ^ (k + 1))) * c N = p ^ N ∧
      (∏ k ∈ range N, (1 - p ^ (k + 1))) * ∑ n ∈ range (N + 1), c n * z ^ n =
        ratioNum (fun n => 1 - p ^ (n + 1)) (fun _ => p * z) N) ∧
    (∀ {R : Type*} [CommRing R] (p z : R) (N : ℕ) (l : ℕ → R),
      (∀ n, ((n + 1 : ℕ) : R) * l n = ∑ k ∈ range N, (p ^ (k + 1)) ^ (n + 1)) →
      (∀ n, ((n + 1 : ℕ) : R) * (1 - p ^ (n + 1)) * l n = p ^ (n + 1) * (1 - p ^ (N * (n + 1)))) ∧
      ∀ M, (∏ n ∈ range M, ((n + 1 : ℕ) : R) * (1 - p ^ (n + 1))) * ∑ n ∈ range M, l n * z ^ (n + 1) =
        num (fun n => ((n + 1 : ℕ) : R) * (1 - p ^ (n + 1))) (fun n => p ^ (n + 1) * (1 - p ^ (N * (n + 1))) * z ^ (n + 1)) M) ∧
    (∀ {R : Type*} [CommRing R] (q : R) (g : ℕ → R), g 0 = 1 → (∀ n, (1 - q ^ (n + 1)) ^ 2 * g (n + 1) = -q ^ (n + 1) * g n) →
      ∀ N : ℕ, (∏ k ∈ range N, (1 - q ^ (k + 1))) ^ 2 * g N = (-1) ^ N * q ^ (N * (N + 1) / 2) ∧
        (∏ k ∈ range N, (1 - q ^ (k + 1))) ^ 2 * ∑ n ∈ range (N + 1), g n =
          ratioNum (fun n => (1 - q ^ (n + 1)) ^ 2) (fun n => -q ^ (n + 1)) N) ∧
    (∀ {R : Type*} [CommRing R] (q qi w : R) (b A : ℕ → R), q * qi = 1 → (q + qi) * w = 1 → b 0 = 0 → b 1 = 1 →
      (∀ m, b (m + 2) = (q + qi) * b (m + 1) - b m) → A 0 = 0 → A 1 = 1 → (∀ j, A (j + 2) = (q ^ 2 + 1) * A (j + 1) - q ^ 2 * A j) →
      (∀ j, A (j + 1) = q ^ j * b (j + 1)) ∧ (∀ j, (q ^ 2 + 1) ^ j * (b (j + 1) * w ^ j) = A (j + 1)) ∧
      ∀ N, q ^ 2 * (q ^ 2 + 1) ^ N * ∑ j ∈ range N, b (j + 1) * w ^ j =
        (q ^ 2 + 1) ^ 2 * ((q ^ 2 + 1) ^ N - A (N + 1)) + (q ^ 2 + 1) * q ^ 2 * A N) ∧
    (∀ (p z : ℝ) (N : ℕ), (∀ k ∈ range N, |p ^ (k + 1) * z| < 1) → (∀ n : ℕ, p ^ (n + 1) ≠ 1) →
      HasSum (fun n : ℕ => p ^ (n + 1) * (1 - p ^ (N * (n + 1))) * z ^ (n + 1) / ((n + 1) * (1 - p ^ (n + 1))))
        (-∑ k ∈ range N, Real.log (1 - p ^ (k + 1) * z))) ∧
    ∀ q : ℝ, 1 < q → ∀ N : ℕ, HasSum (fun j => qi (q + q⁻¹) (j + N + 1) / (q + q⁻¹) ^ (j + N))
      ((q + q⁻¹) ^ 2 * (qi (q + q⁻¹) (N + 1) / (q + q⁻¹) ^ N - qi (q + q⁻¹) N / (q + q⁻¹) ^ (N + 1))) := by
  refine ⟨fun p z c h0 h N => q_exponential h0 h z N, fun p z N l h => logarithm h z, fun q g h0 h N => figure_eight h0 h N,
    fun q qi w b A hq hw b0 b1 hb A0 A1 hA => colour_weight hq hw b0 b1 hb A0 A1 hA, fun p z N hk hp => ?_, fun q hq N => ?_⟩
  · have h := hasSum_sum fun k hkN => Real.hasSum_pow_div_log_of_abs_lt_one (hk k hkN)
    rw [sum_neg_distrib] at h
    convert h using 2 with n
    have a : ((n : ℝ) + 1) ≠ 0 := by positivity
    have b : 1 - p ^ (n + 1) ≠ 0 := sub_ne_zero.2 (hp n).symm
    rw [← sum_div, div_eq_div_iff (mul_ne_zero a b) a, ← power_sum]
    simp only [mul_pow, ← sum_mul]
    ring
  · have h := colour_weight_tail_hasSum q hq N
    rwa [(qi_vals (q + q⁻¹)).2.2.1] at h

end QOU.Transcendental.AppendixSurreals.DividedPowerLadderEvaluation
