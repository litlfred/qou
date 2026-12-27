import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

set_option autoImplicit false

/-!
# The trace of an odd power of the sum of two involutions

Let `γ² = ε² = 1` in any ring `A`, and let `t : A → R` be additive with `t (a b) = t (b a)`, where
`2` can be cancelled in `R`. Then for every `k`

  `t ((γ + ε) ^ (2 k + 1)) = 4 ^ k * (t γ + t ε)`   (`trace_odd_pow`).

The reason is that `S = γ + ε` and `T = γ - ε` anticommute and `S² + T² = 4`.

For the idempotents `P = (1 + γ) / 2` and `P' = (1 - ε) / 2` this says that the trace of
`(P - P') ^ (2 k + 1)` does not depend on `k`; it is the index of the pair (Avron, Seiler and Simon,
*The index of a pair of projections*, 1994). For the Ginsparg–Wilson operator `D = 1 + γ ε`, with
`D* = 1 + ε γ`, one has `D* D = (γ + ε)²`, and `trace_gamma_mul_pow` reads

  `2 t (γ (D* D) ^ k) = 4 ^ k * (t γ + t ε)`   for `k ≥ 1`,

so every power gives the same number up to a known factor. -/

namespace InvolutionPairTrace

variable {A R : Type*} [Ring A] [CommRing R]

section Ring

variable {γ ε : A} (hγ : γ * γ = 1) (hε : ε * ε = 1)
include hγ hε

theorem sum_mul_diff : (γ + ε) * (γ - ε) = -((γ - ε) * (γ + ε)) := by
  have : (γ + ε) * (γ - ε) + (γ - ε) * (γ + ε) = 2 * (γ * γ) - 2 * (ε * ε) := by noncomm_ring
  rw [hγ, hε, sub_self] at this
  exact eq_neg_of_add_eq_zero_left this

theorem sum_sq_add_diff_sq : (γ + ε) * (γ + ε) + (γ - ε) * (γ - ε) = 4 := by
  have : (γ + ε) * (γ + ε) + (γ - ε) * (γ - ε) = 2 * (γ * γ) + 2 * (ε * ε) := by noncomm_ring
  rw [this, hγ, hε]; norm_num

/-- `S` carries `γ` to `ε`. -/
theorem sum_mul_gamma : (γ + ε) * γ = ε * (γ + ε) := by
  rw [add_mul, mul_add, hγ, hε, add_comm]

/-- `D* D = D D* = (γ + ε)²` for `D = 1 + γ ε`, `D* = 1 + ε γ`. -/
theorem overlap_mul : (1 + ε * γ) * (1 + γ * ε) = (γ + ε) ^ 2 := by
  have h : (1 + ε * γ) * (1 + γ * ε) = 1 + γ * ε + ε * γ + ε * (γ * γ) * ε := by noncomm_ring
  rw [h, hγ, mul_one, hε, sq, mul_add, add_mul, add_mul, hγ, hε]; abel

theorem diff_mul_odd_pow (k : ℕ) :
    (γ - ε) * (γ + ε) ^ (2 * k + 1) = -((γ + ε) ^ (2 * k + 1) * (γ - ε)) := by
  have h1 : (γ - ε) * (γ + ε) = -((γ + ε) * (γ - ε)) := by
    rw [sum_mul_diff hγ hε, neg_neg]
  induction k with
  | zero => simpa using h1
  | succ k ih =>
    rw [show 2 * (k + 1) + 1 = (2 * k + 1) + 1 + 1 by ring, pow_succ, pow_succ, ← mul_assoc,
      ← mul_assoc, ih, neg_mul, neg_mul, mul_assoc _ (γ - ε), h1, mul_neg, neg_mul, neg_neg,
      ← mul_assoc, mul_assoc _ (γ - ε), h1, mul_neg, ← mul_assoc]

variable (t : A →+ R) (ht : ∀ a b, t (a * b) = t (b * a)) (h2 : ∀ x : R, x + x = 0 → x = 0)
include ht h2

/-- **The trace of an odd power of `γ + ε` is a fixed multiple of `t γ + t ε`.** -/
theorem trace_odd_pow (k : ℕ) : t ((γ + ε) ^ (2 * k + 1)) = 4 ^ k * (t γ + t ε) := by
  induction k with
  | zero => simp
  | succ k ih =>
    set S := γ + ε with hS
    set T := γ - ε with hT
    have h0 : t (S ^ (2 * k + 1) * (T * T)) = 0 := by
      refine h2 _ ?_
      have h1 : t (S ^ (2 * k + 1) * (T * T)) = t (T * S ^ (2 * k + 1) * T) := by
        rw [← mul_assoc, ht, ← mul_assoc]
      have h3 : t (T * S ^ (2 * k + 1) * T) = -t (S ^ (2 * k + 1) * (T * T)) := by
        rw [diff_mul_odd_pow hγ hε, neg_mul, map_neg, mul_assoc]
      nth_rw 1 [h1, h3]
      exact neg_add_cancel _
    have h4 : S ^ (2 * (k + 1) + 1) = 4 * S ^ (2 * k + 1) - S ^ (2 * k + 1) * (T * T) := by
      have h5 : S * S = 4 - T * T := eq_sub_of_add_eq (sum_sq_add_diff_sq hγ hε)
      rw [show 2 * (k + 1) + 1 = (2 * k + 1) + 1 + 1 by ring, pow_succ, pow_succ, mul_assoc, h5,
        mul_sub]
      congr 1
      exact (Nat.cast_commute 4 (S ^ (2 * k + 1))).symm.eq
    have h6 : t (4 * S ^ (2 * k + 1)) = 4 * t (S ^ (2 * k + 1)) := by
      rw [show (4 : A) * S ^ (2 * k + 1) = 4 • S ^ (2 * k + 1) by rw [nsmul_eq_mul]; norm_num,
        map_nsmul, nsmul_eq_mul]; norm_num
    rw [h4, map_sub, h0, sub_zero, h6, ih, pow_succ]; ring

/-- **Every power of `D* D = (γ + ε)²` gives the same number against `γ`.** -/
theorem trace_gamma_mul_pow (k : ℕ) :
    2 * t (γ * (γ + ε) ^ (2 * (k + 1))) = 4 ^ (k + 1) * (t γ + t ε) := by
  have h1 : t (γ * (γ + ε) ^ (2 * (k + 1))) = t (ε * (γ + ε) ^ (2 * (k + 1))) := by
    rw [show 2 * (k + 1) = (2 * k + 1) + 1 by ring, pow_succ, ← mul_assoc, ht, ← mul_assoc,
      sum_mul_gamma hγ hε, mul_assoc, ← pow_succ', ← pow_succ]
  rw [two_mul]
  nth_rw 2 [h1]
  rw [← map_add, ← add_mul, ← pow_succ', trace_odd_pow hγ hε t ht h2]

end Ring

/-- For operators on a module over a commutative ring, with `γ = 2 P - 1` and `ε = 1 - 2 P'` for
idempotents `P`, `P'` whose ranges and kernels are free, the sum `t γ + t ε` is twice an integer,
`rank P - rank P'`. -/
theorem trace_add_eq_rank_sub {V : Type*} [AddCommGroup V] [Module R V] {P P' : V →ₗ[R] V}
    (hP : IsIdempotentElem P) (hP' : IsIdempotentElem P')
    [Module.Free R (LinearMap.range P)] [Module.Finite R (LinearMap.range P)]
    [Module.Free R (LinearMap.ker P)] [Module.Finite R (LinearMap.ker P)]
    [Module.Free R (LinearMap.range P')] [Module.Finite R (LinearMap.range P')]
    [Module.Free R (LinearMap.ker P')] [Module.Finite R (LinearMap.ker P')] :
    LinearMap.trace R V (2 * P - 1) + LinearMap.trace R V (1 - 2 * P') =
      2 * (((Module.finrank R (LinearMap.range P) : ℤ) - Module.finrank R (LinearMap.range P') : ℤ) :
        R) := by
  have h1 := LinearMap.IsProj.trace (LinearMap.IsIdempotentElem.isProj_range P hP)
  have h2 := LinearMap.IsProj.trace (LinearMap.IsIdempotentElem.isProj_range P' hP')
  rw [two_mul, two_mul, map_sub, map_sub, map_add, map_add, h1, h2]
  push_cast; ring

end InvolutionPairTrace
