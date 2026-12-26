import QOU.Transcendental.MathlibExt.QEulerSeries.Defs
import QOU.Transcendental.MathlibExt.QEulerSeries.IsUnitOneSubPow

/-!
# `(q;q)_n` is a unit for `‖q‖ < 1`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 isUnit_qPoch
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A] [CompleteSpace A]

/-- **`(q;q)_n` is a unit** when `‖q‖ < 1`. -/
theorem isUnit_qPoch {q : A} (hq : ‖q‖ < 1) (n : ℕ) : IsUnit (qPoch q n) :=
  (IsUnit.prod_iff (s := range n)).2 fun i _ =>
    (isUnit_one_sub_pow (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq)).1 i

end MathlibExt.QEulerSeries
