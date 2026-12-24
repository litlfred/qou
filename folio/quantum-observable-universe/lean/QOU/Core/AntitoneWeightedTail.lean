import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith

/-!
# The tail of a weighted sum of a nonnegative nonincreasing sequence

Pure algebra over an ordered commutative ring; no limit, no `ε`.

If `0 ≤ d_{n+1} ≤ d_n` and the weights are nonnegative, then on any window `[N, m)`
`0 ≤ Σ_{n ∈ [N,m)} w_n d_n ≤ (Σ_{n ∈ [N,m)} w_n) · d_N`. With `w_n = 2^{−n−1}` this is the
remainder of the Hasse series at a real `s > 0`
(`QOU.Transcendental.Zeta.HasseGeometricCut`): the tail is at most `2^{−N} d_N`, the next
difference, so a truncated sum is a located cut whose remainder is computed with it.
-/

set_option autoImplicit false

namespace QOU.Core.AntitoneWeightedTail

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The window bound.** -/
theorem weighted_tail_le {d w : ℕ → R} (hd0 : ∀ n, 0 ≤ d n) (hd : ∀ n, d (n + 1) ≤ d n)
    (hw : ∀ n, 0 ≤ w n) (N m : ℕ) :
    0 ≤ ∑ n ∈ Ico N m, w n * d n ∧ ∑ n ∈ Ico N m, w n * d n ≤ (∑ n ∈ Ico N m, w n) * d N := by
  have hanti : ∀ {a b : ℕ}, a ≤ b → d b ≤ d a := fun {a b} hab => by
    induction b, hab using Nat.le_induction with
    | base => exact le_rfl
    | succ b _ ih => exact (hd b).trans ih
  refine ⟨sum_nonneg fun n _ => mul_nonneg (hw n) (hd0 n), ?_⟩
  rw [sum_mul]
  exact sum_le_sum fun n hn => mul_le_mul_of_nonneg_left (hanti (mem_Ico.1 hn).1) (hw n)

end QOU.Core.AntitoneWeightedTail
