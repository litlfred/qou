import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.Order.Ring.Defs

/-!
# Archimedean reading of the Haar normalisation: `∫ 1 > 0`

On the substrate side `c = ∫ ∘ η` lives in `End(𝟙)`, a ring with no order, and the
core asks only that `c` be invertible. After the archimedean wall, the Haar
integral becomes a functional `φ` on a star algebra `B` with values in an ordered
ring `R`. If `φ` is positive (`φ (x⋆ x) ≥ 0`) then `φ 1 ≥ 0`; if it is also
faithful (`φ (x⋆ x) = 0` only for `x = 0`) then `φ 1 > 0`. Positivity alone does
not give strictness: faithfulness is the extra premise.

This file is on the archimedean side of the wall: it uses an order on `R`.
-/

namespace QOU.VariationalBicomplex

variable {B R : Type*} [Ring B] [StarRing B] [Ring R] [PartialOrder R]

/-- **A positive state takes a non-negative value on the unit.** -/
theorem haar_unit_nonneg (φ : B → R) (hpos : ∀ x : B, 0 ≤ φ (star x * x)) :
    0 ≤ φ 1 := by
  simpa using hpos 1

/-- **A faithful positive state takes a strictly positive value on the unit.** -/
theorem haar_unit_pos [Nontrivial B] (φ : B → R)
    (hpos : ∀ x : B, 0 ≤ φ (star x * x))
    (hfaith : ∀ x : B, φ (star x * x) = 0 → x = 0) :
    0 < φ 1 := by
  refine lt_of_le_of_ne (haar_unit_nonneg φ hpos) fun h => one_ne_zero (hfaith 1 ?_)
  simpa using h.symm

end QOU.VariationalBicomplex
