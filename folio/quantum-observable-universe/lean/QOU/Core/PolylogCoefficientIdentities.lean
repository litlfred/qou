import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import QOU.Core.PolylogTermAlgebra

/-!
# Exact coefficient identities behind the polylogarithm duplication and distribution relations

Bean `qou-ifwe` (archimedean rewrite, issue #12311). The duplication relation
`2^s (Li_s z + Li_s (-z)) = 2 Li_s (z²)` and the distribution relation
`∑_{j<N} Li_s (ζ^j z) = N^{1-s} Li_s (z^N)` are, before any series is summed, identities between
the exact rational coefficients `cₙ = 1/nˢ` of `Li_s`:

* `ratCoeff_mul`: `N^s · c_{N k} = c_k` (`N ≥ 1`).
* `dup_coeff`: `2^s (cₙ + (−1)ⁿ cₙ) = 2 · [n even] · c_{n/2}`.
* `dist_coeff`: `∑_{j<N} (ζ^j)ⁿ cₙ = N · [N ∣ n] · cₙ` for a primitive `N`-th root of unity `ζ`.

Nothing here sums a series. The analytic forms (tsum identities on `‖z‖ < 1`) were stated in
`QOU.Transcendental.MathlibExt.Polylog.Basic` and are retired to the Recycle Bin (fsh-guts,
`retired-blocks/polylog-duplication-distribution`); they follow from these identities by
evaluating the coefficient series termwise.
-/

namespace Polylog

/-- The exact rational coefficients of `Li_s`: `c₀ = 0`, `cₙ = 1/nˢ`. -/
def ratCoeff (s n : ℕ) : ℚ := if n = 0 then 0 else 1 / (n : ℚ) ^ s

/-- `N^s · c_{N k} = c_k` for `N ≥ 1`. -/
theorem ratCoeff_mul (s : ℕ) {N : ℕ} (hN : 0 < N) (k : ℕ) :
    (N : ℚ) ^ s * ratCoeff s (N * k) = ratCoeff s k := by
  unfold ratCoeff
  by_cases hk : k = 0
  · simp [hk]
  · have hNk : N * k ≠ 0 := Nat.mul_ne_zero hN.ne' hk
    have hN' : (N : ℚ) ≠ 0 := by exact_mod_cast hN.ne'
    have hk' : (k : ℚ) ≠ 0 := by exact_mod_cast hk
    simp only [hNk, hk, if_false]
    push_cast
    rw [mul_pow, one_div, one_div, mul_inv, ← mul_assoc,
      mul_inv_cancel₀ (pow_ne_zero _ hN'), one_mul]

/-- Duplication, coefficient form: `2^s (cₙ + (−1)ⁿ cₙ) = 2 · [n even] · c_{n/2}`. -/
theorem dup_coeff (s n : ℕ) :
    (2 : ℚ) ^ s * (ratCoeff s n + (-1) ^ n * ratCoeff s n)
      = 2 * (if Even n then ratCoeff s (n / 2) else 0) := by
  by_cases h : Even n
  · obtain ⟨k, rfl⟩ := h
    have h2 : k + k = 2 * k := by ring
    have hk : (k + k) / 2 = k := by omega
    rw [if_pos ⟨k, rfl⟩, hk, h2, Even.neg_one_pow ⟨k, by ring⟩]
    have := ratCoeff_mul s (N := 2) (by norm_num) k
    push_cast at this
    linear_combination 2 * this
  · rw [if_neg h, Odd.neg_one_pow (Nat.not_even_iff_odd.mp h)]
    ring

/-- Distribution, coefficient form: the roots-of-unity average keeps exactly the multiples of `N`. -/
theorem dist_coeff (s : ℕ) {N : ℕ} {ζ : ℂ} (hζ : IsPrimitiveRoot ζ N) (n : ℕ) :
    ∑ j ∈ Finset.range N, (ζ ^ j) ^ n * (ratCoeff s n : ℂ)
      = if N ∣ n then (N : ℂ) * (ratCoeff s n : ℂ) else 0 := by
  have h := sum_range_pow_pow_eq hζ n
  have e : ∀ j, (ζ ^ j) ^ n = (ζ ^ n) ^ j := fun j => by rw [← pow_mul, ← pow_mul, mul_comm]
  simp_rw [e]
  rw [← Finset.sum_mul, h]
  split_ifs <;> simp

end Polylog
