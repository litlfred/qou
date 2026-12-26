import Mathlib.Algebra.Order.Group.Unbundled.Abs
import Mathlib.Algebra.Order.Ring.Abs

/-!
# QOU.Core.Band — the parameters of a band of arcs

A band is a family of arcs `|x| ≤ 2`, one for each `j`. The arcs with `δ j = 0` are open and shorter: `|x| < 1`.

* `band_side`: the points `ε x`, `ε = ± 1`, `x ≥ 0`, of an arc.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- The parameters of a band whose arcs `δ j = 0` are open and shorter. -/
abbrev Band {J : Type*} (δ : J → R) : Type _ := {y : R × J // |y.1| ≤ 2 ∧ (δ y.2 = 0 → |y.1| < 1)}

/-- The sides `ε = ± 1` of a band. -/
theorem band_side [IsStrictOrderedRing R] {j x ε : R} (hε : ε = 1 ∨ ε = -1) (h0 : 0 ≤ x) (h2 : x ≤ 2)
    (h : j = 0 → x < 1) : |ε * x| ≤ 2 ∧ (j = 0 → |ε * x| < 1) := by
  rcases hε with rfl | rfl
  · rw [one_mul, abs_of_nonneg h0]; exact ⟨h2, h⟩
  · rw [neg_one_mul, abs_neg, abs_of_nonneg h0]; exact ⟨h2, h⟩

end QOU.Core.SimplexGluing
