import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfEqTsumEulerTerm

/-!
# `QEulerSeries`, step 16 of 21: `pochInf_shift`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 pochInf_shift
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A] [NormOneClass A]
variable [CompleteSpace A]

theorem pochInf_shift {q : A} (hq : ‖q‖ < 1) (z : A) :
    pochInf q z = (1 - z) * pochInf q (z * q) := by
  rw [pochInf_eq_tsum_eulerTerm hq, pochInf_eq_tsum_eulerTerm hq, tsum_eulerTerm_shift hq]

end MathlibExt.QEulerSeries
