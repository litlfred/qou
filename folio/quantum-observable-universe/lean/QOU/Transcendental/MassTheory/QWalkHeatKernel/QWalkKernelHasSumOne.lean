import QOU.Transcendental.MassTheory.QWalkHeatKernel.QWalkKernelHasSumGenFun

/-!
# `QWalkHeatKernel`, step 6 of 8: `qWalkKernel_hasSum_one`

Split from `QOU.Transcendental.MassTheory.QWalkHeatKernel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QWalkHeatKernel.lean`.

Archimedean step: T2 qWalkKernel_hasSum_one
-/

set_option autoImplicit false
open scoped Nat
namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-- **The kernel is a probability kernel** (`z = 1`): `Σ_n P_t(n) = 1`. -/
theorem qWalkKernel_hasSum_one (q t : ℝ) (hq : q ≠ 0) :
    HasSum (fun n : ℤ => qWalkKernel q t n) 1 := by
  have h := qWalkKernel_hasSum_genFun q t 1 hq one_ne_zero
  simp only [one_zpow, mul_one, inv_one, qTwo, Ring.inverse_eq_inv', sub_self, mul_zero, Real.exp_zero] at h
  exact h

end QOU.Transcendental.MassTheory.QWalkHeatKernel
