import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfSelfSplit
import QOU.Transcendental.MathlibExt.QEulerSeries.IsUnitPochInf

/-!
# The Jackson sum in a complete normed commutative ring

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 hasSum_jackson_ring
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- **The Jackson sum equals the product**:
`Σ_n zⁿ (q^{n+1};q)_∞ = (q;q)_∞ / (z;q)_∞` for `‖q‖, ‖z‖ < 1`. -/
theorem hasSum_jackson_ring {q z : A} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    HasSum (fun n => z ^ n * pochInf q (q ^ (n + 1)))
      (pochInf q q * Ring.inverse (pochInf q z)) := by
  rw [(isUnit_pochInf hq hz).2]
  refine ((summable_recTerm hq hz).of_norm.hasSum.mul_left (pochInf q q)).congr_fun fun n => ?_
  have h := Ring.mul_inverse_cancel _ (isUnit_qPoch hq n)
  rw [pochInf_self_split hq n, recTerm]
  linear_combination -(z ^ n * pochInf q (q ^ (n + 1))) * h

end MathlibExt.QEulerSeries
