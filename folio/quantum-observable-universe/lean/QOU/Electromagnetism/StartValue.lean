import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-! A start value at the short end and the weak part. `L` is the logarithm of the ratio of lengths, `w` and
`T` the weak part and the whole inverse strength at the short end, `a` the loss of the weak part and `b` the
gain of the whole per unit of `L`. -/

namespace QOU.Electromagnetism.StartValue

/-- If the weak part is still positive at the long end and is at most the whole at the start, the whole at
the long end is bounded by the start value alone, without `L`. -/
theorem whole_bounded {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b L w T : R} (hb : 0 < b) (hw : w ≤ T) (h : 0 < w - a * L) :
    a * (T + b * L) < (a + b) * T := by
  have h1 : a * L < T := by linarith
  have h2 := mul_lt_mul_of_pos_left h1 hb
  nlinarith

end QOU.Electromagnetism.StartValue
