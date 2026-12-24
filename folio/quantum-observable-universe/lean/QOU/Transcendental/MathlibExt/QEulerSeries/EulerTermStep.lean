import QOU.Transcendental.MathlibExt.QEulerSeries.RecTermStep

/-!
# `QEulerSeries`, step 6 of 21: `eulerTerm_step`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 eulerTerm_step
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A]

theorem eulerTerm_step [CompleteSpace A] {q : A} (hq : ‖q‖ < 1) (z : A) (n : ℕ) :
    eulerTerm q z (n + 1) * (1 - q ^ (n + 1)) = -(z * q ^ n) * eulerTerm q z n := by
  have hu : ∀ j : ℕ, IsUnit (1 - q ^ (j + 1)) :=
    (isUnit_one_sub_pow (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq)).1
  have h := Ring.inverse_mul_cancel _ (hu n)
  rw [eulerTerm, eulerTerm, qPoch_succ, tri_succ, Ring.mul_inverse_rev]
  linear_combination (-1) ^ (n + 1) * q ^ (tri n + n) * z ^ (n + 1) * Ring.inverse (qPoch q n) * h

end MathlibExt.QEulerSeries
