import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfEqTsumEulerTerm

/-!
# `(z;q)_∞` is a unit for `‖z‖ < 1`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 isUnit_pochInf
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- **`(z;q)_∞` is a unit**, with inverse `Σ zⁿ/(q;q)_n`, when `‖q‖, ‖z‖ < 1`. -/
theorem isUnit_pochInf {q z : A} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    IsUnit (pochInf q z) ∧ Ring.inverse (pochInf q z) = ∑' n, recTerm q z n := by
  have h := pochInf_mul_tsum_recTerm hq hz
  let u : Aˣ := Units.mkOfMulEqOne _ _ h
  exact ⟨u.isUnit, Ring.inverse_unit u⟩

end MathlibExt.QEulerSeries
