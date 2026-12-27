import QOU.Core.QPochhammerPoleCount
import Mathlib.Algebra.Star.SelfAdjoint
import Mathlib.Tactic

/-!
# The zeros of `(x; q)_n` are not a cusp condition

Write `(x; q)_n = ∏_{k<n} (1 − x qᵏ)`.

* The equation `(x; q)_n = 0` depends on `x`. So it is not equivalent to a condition that does
  not mention `x`, such as the completeness of a cusp (`no_condition_free_of_x`).
* When `q` is fixed by an involution, so is every root (`root_star_eq`). For complex conjugation:
  if `q` is real then every root is real, so no root lies in the upper half plane, where the
  shapes of ideal tetrahedra lie.

The limit of `1/(x; q)_n` is in `QOU.Transcendental.MassTheory.QProductZerosNotCusps`.
-/

namespace QOU.MassTheory.QProductZerosNotCusps

open QOU.Core.QPochhammerPoleCount

variable {K : Type*} [CommRing K]

/-- For `n ≥ 1` no proposition `P` that is free of `x` is equivalent to `(x; q)_n = 0`. -/
theorem no_condition_free_of_x [IsDomain K] (q : K) {n : ℕ}
    (hn : 1 ≤ n) (P : Prop) : ¬ ∀ x : K, qDenom q x n = 0 ↔ P := by
  intro h
  have h1 : qDenom q 1 n = 0 := (qDenom_eq_zero_iff q 1 n).2 ⟨0, hn, by simp⟩
  have h0 : qDenom q 0 n ≠ 0 := by simp [qDenom]
  exact h0 ((h 0).2 ((h 1).1 h1))

/-- If an involution fixes `q`, it fixes every root of `(x; q)_n`. For complex conjugation: when
`q` is real, every root is real. -/
theorem root_star_eq [IsDomain K] [StarRing K] {q x : K} (hq : star q = q) {n : ℕ}
    (h : qDenom q x n = 0) : star x = x := by
  obtain ⟨k, -, hk⟩ := (qDenom_eq_zero_iff q x n).1 h
  have hs : star x * q ^ k = 1 := by
    have := congrArg star hk
    rwa [star_mul', star_pow, hq, star_one] at this
  linear_combination x * hs - star x * hk

theorem qDenom_succ (q x : K) (n : ℕ) :
    qDenom q x (n + 1) = qDenom q x n * (1 - x * q ^ n) := Finset.prod_range_succ _ _

end QOU.MassTheory.QProductZerosNotCusps
