import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The strength of a charge at a length

Exact steps behind a running strength. Logarithms of lengths are written as elements `L`, `l` of the
ring, and `x` stands for the inverse strength. No measured value and no logarithm appears.

* `ratio_of_lengths`: the ratio of the lengths that a given inverse strength needs.
* `light_time_at_one_length`: as long as charged matter still contributes (`b ≠ 0`), a meeting can take
  exactly the light time at one length only.
* `no_own_term_excluded`: if the part of a field from matter has the sign of self-coupling, the field
  cannot start without a term of its own.
* `no_fixed_strength`: two positive terms of the running leave only strength zero fixed.
-/

namespace QOU.Electromagnetism.StrengthAtALength

/-- `x` at the long end, `x₀` at the short end, `N` the sum of the squared charges, `s` the sum of the
logarithms of the masses weighted with them. -/
theorem ratio_of_lengths {R : Type*} [CommRing R] (x x₀ b N L s : R) :
    x = x₀ + b * (N * L - s) ↔ b * N * L = x - x₀ + b * s := by
  constructor <;> intro h <;> linear_combination -h

/-- With `k = 2 c ln q` and `x` the inverse strength, a meeting takes exactly the light time when
`k x = 1`. As long as charged
matter still contributes, so that `x` changes with the length (`b ≠ 0`), this holds at one length only. -/
theorem light_time_at_one_length {R : Type*} [CommRing R] [IsDomain R] {k x₀ b l₀ l l' : R}
    (hb : b ≠ 0) (hk : k ≠ 0) (h : k * (x₀ + b * (l - l₀)) = 1)
    (h' : k * (x₀ + b * (l' - l₀)) = 1) : l = l' := by
  apply sub_eq_zero.mp
  have e : k * b * (l - l') = 0 := by linear_combination h - h'
  exact (mul_eq_zero.mp e).resolve_left (mul_ne_zero hk hb)

/-- No term of its own at the short end, and a negative part from matter and self-coupling. -/
theorem no_own_term_excluded {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {b L x : R} (hb : b < 0) (hL : 0 < L) (h : x = 0 + b * L) : x < 0 := by
  rw [h, zero_add]; exact mul_neg_of_neg_of_pos hb hL

/-- Only the strength zero is fixed. -/
theorem no_fixed_strength {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {b₁ b₂ y : R} (h₁ : 0 < b₁) (h₂ : 0 ≤ b₂) (hy : 0 ≤ y) (h : y ^ 2 * (b₁ + b₂ * y) = 0) :
    y = 0 := by
  have p : 0 < b₁ + b₂ * y := by positivity
  rcases mul_eq_zero.mp h with h | h
  · exact pow_eq_zero_iff (two_ne_zero) |>.mp h
  · exact absurd h p.ne'

end QOU.Electromagnetism.StrengthAtALength
