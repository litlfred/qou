import Mathlib.Algebra.Group.Idempotent
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Abel

/-!
# Comparing two idempotents by absorption and trace

For idempotents `e ≤ f` in any ring (that is, `f e = e = e f`) the difference `f - e` is again an
idempotent. Over a field of characteristic zero its trace is the dimension of its range, so equal
traces force `e = f` (`QOU.Mass.IdempotentTraceRigidity.eq_of_le_of_trace_eq`).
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
