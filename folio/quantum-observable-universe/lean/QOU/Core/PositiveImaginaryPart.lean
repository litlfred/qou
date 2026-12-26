import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Order.Defs.PartialOrder

/-!
# Elements with positive imaginary part

Let `f : A → B` be additive, with an order on `B`. If `f z > 0`, then `z ≠ 0`. If moreover `A` is a ring with
`f 1 = 0`, then `1 - z ≠ 0`.

For `A = ℂ` and `f = Im` this says that `z` and `1 - z` are not zero on the upper half plane. The uses are in
`QOU/Transcendental/BraidKnotOctonion/IdealTetLawOfSines/` (per-theorem transcendental strangler, bean `qou-tnz6`).
-/

set_option autoImplicit false

namespace QOU.Core.PositiveImaginaryPart

variable {A B : Type*} [AddCommGroup B] [Preorder B]

/-- If an additive map is positive at `z`, then `z ≠ 0`. -/
theorem ne_zero_of_map_pos [AddCommGroup A] (f : A →+ B) {z : A} (hz : 0 < f z) : z ≠ 0 := by
  rintro rfl
  rw [map_zero] at hz
  exact lt_irrefl _ hz

/-- If an additive map is zero at `1` and positive at `z`, then `1 - z ≠ 0`. -/
theorem one_sub_ne_zero_of_map_pos [Ring A] (f : A →+ B) (h1 : f 1 = 0) {z : A} (hz : 0 < f z) : 1 - z ≠ 0 := by
  intro h
  rw [← sub_eq_zero.1 h, h1] at hz
  exact lt_irrefl _ hz

end QOU.Core.PositiveImaginaryPart
