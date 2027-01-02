import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Odd operators between the curves and the strands of a chain

Curve `j` touches the strands `j` and `j+1`. Let `a` be the part of the square on the first strand and `b` the part on
the second one. The chain form asks `a + b = 1 + t` at each curve, and `b a' = t` for the next curve.

* `uniform_two`: if all curves are alike, then `a = 1` or `a = t`, up to zero divisors. These are the two directions.
* `next_curve`: without that condition `a` is free at the first curve, and each `a` fixes the next one.
-/

namespace QOU.Electromagnetism.MasslessRow

variable {R : Type*} [CommRing R]

theorem uniform_two (a b t : R) (h : a + b = 1 + t) (k : b * a = t) : (a - 1) * (a - t) = 0 := by
  linear_combination a * h - k

theorem next_curve (a b b' a' t : R) (h : a + b = 1 + t) (hb : b * b' = 1) (k : b * a' = t) :
    a' = b' * t ∧ (1 + t - a) * a' = t := by
  constructor
  · linear_combination b' * k - a' * hb
  · linear_combination k - a' * h

end QOU.Electromagnetism.MasslessRow
