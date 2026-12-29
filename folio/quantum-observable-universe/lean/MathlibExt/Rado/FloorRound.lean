/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Algebra.Order.Round

/-!
# Floors and rounding at a sector of `k` equal parts

The floor and rounding steps of `QOU.Transcendental.MathlibExt.Rado.ChainLoop` and
`QOU.Transcendental.MathlibExt.Rado.Fan` that use no analysis. They are stated with the
denominators cleared, so they hold in any ordered ring with a floor:

* `min_floor_mul_eq_of_mul_eq`: if `k t = i + s` with `0 ≤ s < 1` and `i < k`, the sector index
  `min ⌊k t⌋₊ (k - 1)` of `t` is `i`;
* `round_eq_of_mul_eq`: if `x m = t` with `m > 0` and `-m ≤ 2 (t - n m) < m`, then
  `round x = n` (the ring form of `round (t / m) = n`).

`ChainLoop` and `Fan` use them with the ring `ℝ` and `t = (i + s) / k`, `x = t / m`.

TODO upstream: `Mathlib.Algebra.Order.Round` (`round_eq_of_two_mul_sub` is the ring form of
`round_eq_zero_iff`, which Mathlib states over a field).
-/

set_option autoImplicit false

namespace MathlibExt.Rado

section Floor

variable {K : Type*} [Semiring K] [LinearOrder K] [IsStrictOrderedRing K] [FloorSemiring K]

/-- A point `t` with `k t = i + s`, `0 ≤ s < 1`, `i < k`, lies in the `i`-th of `k` sectors. -/
theorem min_floor_mul_eq_of_mul_eq {k i : ℕ} (hi : i < k) {s t : K} (h0 : 0 ≤ s) (h1 : s < 1)
    (ht : (k : K) * t = i + s) : min ⌊(k : K) * t⌋₊ (k - 1) = i := by
  have hf : ⌊(k : K) * t⌋₊ = i := by
    rw [ht, Nat.floor_eq_iff (add_nonneg (Nat.cast_nonneg i) h0)]
    exact ⟨le_add_of_nonneg_right h0, add_lt_add_right h1 _⟩
  rw [hf]; omega

end Floor

section Round

variable {α : Type*} [Ring α] [LinearOrder α] [IsStrictOrderedRing α] [FloorRing α]

/-- The ring form of `round_eq_zero_iff`: `-1 ≤ 2 x < 1` gives `round x = 0`. -/
theorem round_eq_zero_of_two_mul {x : α} (h1 : -1 ≤ 2 * x) (h2 : 2 * x < 1) : round x = 0 := by
  rcases le_or_gt 0 x with hx | hx
  · have hx1 : x < 1 := by
      have : x ≤ 2 * x := by rw [two_mul]; exact le_add_of_nonneg_left hx
      exact this.trans_lt h2
    have hfl : ⌊x⌋ = 0 := Int.floor_eq_zero_iff.2 ⟨hx, hx1⟩
    have hfr : Int.fract x = x := Int.fract_eq_self.2 ⟨hx, hx1⟩
    rw [round, hfr, ite_eq_left h2, hfl]
  · have hxm : -1 < x := by
      have : 2 * x < x := by rw [two_mul]; exact add_lt_of_neg_left x hx
      exact h1.trans_lt this
    have hfl : ⌊x⌋ = -1 := by
      rw [Int.floor_eq_iff]; push_cast
      exact ⟨hxm.le, by rw [neg_add_cancel]; exact hx⟩
    have hfr : Int.fract x = x + 1 := by
      rw [Int.fract, hfl]; push_cast; rw [sub_neg_eq_add]
    have hc : ⌈x⌉ = 0 := by
      rw [Int.ceil_eq_iff]; push_cast
      exact ⟨by rw [zero_sub]; exact hxm, hx.le⟩
    have hn : ¬ 2 * Int.fract x < 1 := by
      rw [hfr, not_lt, mul_add, mul_one]
      have : (1 : α) = -1 + 2 := by rw [neg_add_eq_sub]; norm_num
      rw [this]; exact add_le_add_left h1 2
    rw [round, ite_eq_right hn, hc]

/-- `-1 ≤ 2 (x - n) < 1` gives `round x = n`. -/
theorem round_eq_of_two_mul_sub {x : α} (n : ℤ) (h1 : -1 ≤ 2 * (x - n)) (h2 : 2 * (x - n) < 1) :
    round x = n := by
  have h := round_eq_zero_of_two_mul h1 h2
  rw [round_sub_intCast] at h
  exact sub_eq_zero.1 h

/-- The ring form of `round (t / m) = n`: if `x m = t`, `0 < m` and `-m ≤ 2 (t - n m) < m`,
then `round x = n`. -/
theorem round_eq_of_mul_eq {m t x : α} (hm : 0 < m) (hx : x * m = t) (n : ℤ)
    (h1 : -m ≤ 2 * (t - n * m)) (h2 : 2 * (t - n * m) < m) : round x = n := by
  have e : 2 * (t - n * m) = 2 * (x - n) * m := by
    rw [← hx, mul_assoc, sub_mul]
  rw [e] at h1 h2
  refine round_eq_of_two_mul_sub n ?_ ?_
  · rw [← neg_one_mul] at h1
    exact le_of_mul_le_mul_right h1 hm
  · exact lt_of_mul_lt_mul_right (h2.trans_le (one_mul m).symm.le) hm.le

end Round

end MathlibExt.Rado
