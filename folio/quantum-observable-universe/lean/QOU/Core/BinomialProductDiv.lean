import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic

/-!
# `∏_{j<k} (n − j) = C(n, k) · ∏_{j<k} (j + 1)` in a commutative semiring

Moved from `QOU.Transcendental.BraidKnotOctonion.QBinomialHornSplit` (where it was stated over
`ℝ`) by the per-theorem transcendental strangler (issue #11909) and stated without
division over any commutative semiring.
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Knot.FigureEightVolume

open Finset

/-- **The binomial coefficient as a product, without division**, over any commutative semiring:
`∏_{j<k} (n − j) = C(n, k) · ∏_{j<k} (j + 1)`. Over a field of characteristic zero the second
product can be divided out. -/
theorem prod_range_sub_eq_choose_mul {R : Type*} [CommSemiring R] (n k : ℕ) :
    ∏ j ∈ range k, ((n - j : ℕ) : R) = (n.choose k : R) * ∏ j ∈ range k, ((j + 1 : ℕ) : R) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h : ((n.choose (k + 1) : ℕ) : R) * ((k + 1 : ℕ) : R) = n.choose k * ((n - k : ℕ) : R) := by
      rw [← Nat.cast_mul, Nat.choose_succ_right_eq, Nat.cast_mul]
    rw [prod_range_succ, prod_range_succ, ih, mul_right_comm, ← h]
    ring

end QOU.Knot.FigureEightVolume
