import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic

/-!
# `∏_{j<k} (n − j)/(j + 1) = C(n, k)` in a field of characteristic zero

Moved from `QOU.Transcendental.BraidKnotOctonion.QBinomialHornSplit` (where it was stated over
`ℝ`) by the per-theorem transcendental strangler (issue #11909) and generalised to any field of
characteristic zero. Name and namespace are unchanged; the `ℝ` case is `K := ℝ`.
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Knot.FigureEightVolume

open Finset

/-- `∏_{j<k} (n − j)/(j + 1) = C(n, k)`. -/
theorem prod_range_div_eq_choose {K : Type*} [Field K] [CharZero K] (n : ℕ) : ∀ k, k ≤ n →
    ∏ j ∈ range k, (((n - j : ℕ) : K) / ((j + 1 : ℕ) : K)) = (n.choose k : K)
  | 0, _ => by simp
  | k + 1, hk => by
    rw [prod_range_succ, prod_range_div_eq_choose n k (by omega)]
    have h := Nat.choose_succ_right_eq n k
    have hk1 : ((k + 1 : ℕ) : K) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero k
    rw [mul_div_assoc', div_eq_iff hk1]
    exact_mod_cast h.symm

end QOU.Knot.FigureEightVolume
