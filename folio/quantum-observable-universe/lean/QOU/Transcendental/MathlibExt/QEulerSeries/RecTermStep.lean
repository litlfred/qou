import QOU.Transcendental.MathlibExt.QEulerSeries.SummableOfStep

/-!
# `QEulerSeries`, step 5 of 21: `recTerm_step`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 recTerm_step
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A]

theorem recTerm_step [CompleteSpace A] {q : A} (hq : ‖q‖ < 1) (z : A) (n : ℕ) :
    recTerm q z (n + 1) * (1 - q ^ (n + 1)) = z * recTerm q z n := by
  have hu : ∀ j : ℕ, IsUnit (1 - q ^ (j + 1)) :=
    (isUnit_one_sub_pow (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq)).1
  have h := Ring.inverse_mul_cancel _ (hu n)
  rw [recTerm, recTerm, qPoch_succ, Ring.mul_inverse_rev]
  linear_combination z ^ (n + 1) * Ring.inverse (qPoch q n) * h

end MathlibExt.QEulerSeries
