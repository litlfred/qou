import Mathlib.Algebra.Group.Idempotent
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Abel

/-!
# Comparing two idempotents by absorption

For idempotents `e ≤ f` in any ring (that is, `f e = e = e f`) the difference `f - e` is again an
idempotent, orthogonal to `e`. So `e = f` as soon as `f - e` vanishes, which a count of
independent vectors decides over any integral domain
(`HeckeTemperleyLieb.Sl3JimboTower.eq_of_le_of_linearIndependent`).
-/

namespace IsIdempotentElem

variable {R : Type*} [Ring R] {e f : R}

/-- If `f e = e` and `e f = e`, the difference `f - e` of two idempotents is an idempotent. -/
theorem sub_of_le (he : IsIdempotentElem e) (hf : IsIdempotentElem f)
    (hfe : f * e = e) (hef : e * f = e) : IsIdempotentElem (f - e) := by
  unfold IsIdempotentElem
  rw [sub_mul, mul_sub, mul_sub, hf.eq, hfe, hef, he.eq]
  abel

end IsIdempotentElem
