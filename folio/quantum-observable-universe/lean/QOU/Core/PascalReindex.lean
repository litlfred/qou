import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Pascal reindexing of a Leibniz-type binomial sum, over a commutative ring

`Taylor47.pascal_reindex` is the index step of the general Leibniz rule: the two sums that
arise when one more derivative falls on either factor of `∑ₖ C(n,k) aₖ b_{n−k}` recombine,
by Pascal's rule `C(n+1, k+1) = C(n, k) + C(n, k+1)`, into the same sum at `n + 1`. It is a
statement about finite sums of products with integer coefficients, so it holds over every
commutative ring.

It was moved out of `QOU/Transcendental/BraidsAndKnots/QBetaPerBlockChiClosedFormsReal.lean`
(strangler ratchet `transcendental-per-theorem`), where it was stated over `ℝ`; the name and
namespace are unchanged, and the real Taylor-coefficient proofs use it at `R = ℝ`.
-/

namespace QOU.BraidKnot

open Finset

variable {R : Type*} [CommRing R]

/-- **Pascal reindex.** `∑ₖ C(n,k) a_{k+1} b_{n−k} + ∑ₖ C(n,k) aₖ b_{n−k+1}
= ∑ₖ C(n+1,k) aₖ b_{n+1−k}`. -/
lemma Taylor47.pascal_reindex (n : ℕ) (a b : ℕ → R) :
    (∑ k ∈ range (n + 1), (n.choose k : R) * a (k + 1) * b (n - k))
      + (∑ k ∈ range (n + 1), (n.choose k : R) * a k * b (n - k + 1))
    = ∑ k ∈ range (n + 2), ((n + 1).choose k : R) * a k * b (n + 1 - k) := by
  set Core := ∑ k ∈ range n, (n.choose (k + 1) : R) * a (k + 1) * b (n - k) with hCore
  set S1 := ∑ k ∈ range (n + 1), (n.choose k : R) * a (k + 1) * b (n - k) with hS1
  have hCoreExt : ∑ x ∈ range (n + 1), (n.choose (x + 1) : R) * a (x + 1) * b (n - x) = Core := by
    rw [hCore, Finset.sum_range_succ]
    have hz : (n.choose (n + 1) : R) = 0 := by
      rw [Nat.choose_eq_zero_of_lt (Nat.lt_succ_self n), Nat.cast_zero]
    rw [hz]; ring
  have hT : (∑ k ∈ range (n + 2), ((n + 1).choose k : R) * a k * b (n + 1 - k))
      = S1 + Core + a 0 * b (n + 1) := by
    rw [Finset.sum_range_succ' (fun k => ((n + 1).choose k : R) * a k * b (n + 1 - k)) (n + 1)]
    simp only [Nat.succ_sub_succ, Nat.choose_zero_right, Nat.cast_one, Nat.sub_zero, one_mul]
    have hsplit : ∑ x ∈ range (n + 1), ((n + 1).choose (x + 1) : R) * a (x + 1) * b (n - x)
        = S1 + Core := by
      rw [← hCoreExt, hS1, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro x _
      rw [Nat.choose_succ_succ]; push_cast; ring
    rw [hsplit]
  have hS2 : (∑ k ∈ range (n + 1), (n.choose k : R) * a k * b (n - k + 1))
      = Core + a 0 * b (n + 1) := by
    rw [Finset.sum_range_succ' (fun k => (n.choose k : R) * a k * b (n - k + 1)) n, hCore]
    simp only [Nat.choose_zero_right, Nat.cast_one, Nat.sub_zero, one_mul]
    congr 1
    apply Finset.sum_congr rfl
    intro k hk
    have hk' : k < n := Finset.mem_range.mp hk
    rw [show n - (k + 1) + 1 = n - k from by omega]
  rw [hT, hS2]; ring

end QOU.BraidKnot
