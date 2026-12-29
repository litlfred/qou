import Mathlib.Tactic.LinearCombination

/-!
# A fractional linear map near the point it sends to infinity

Let `ad - bc = 1` in a commutative ring, let `c` have the inverse `c'` and `w` the inverse `w'`. At
the point `-d/c + w` the denominator of `γ` is `cw`, and the value of `γ` is `a/c - 1/(c² w)`.
-/

set_option autoImplicit false

namespace MathlibExt.MoebiusAtCusp

variable {R : Type*} [CommRing R]

/-- The denominator at `-d/c + w`. -/
theorem denom_eq {c d c' : R} (hc : c * c' = 1) (w : R) : c * (-(d * c') + w) + d = c * w := by
  linear_combination -d * hc

/-- The value at `-d/c + w`. -/
theorem value_eq {a b c d c' w w' : R} (h : a * d - b * c = 1) (hc : c * c' = 1)
    (hw : w * w' = 1) :
    (a * (-(d * c') + w) + b) * (c' * w') = a * c' - c' ^ 2 * w' := by
  linear_combination -c' ^ 2 * w' * h + (-b * c' * w') * hc + a * c' * hw

end MathlibExt.MoebiusAtCusp
