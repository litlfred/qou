import QOU.Transcendental.MassTheory.QWalkHeatKernel.QWalkKernelHasSumOne

/-!
# `QWalkHeatKernel`, step 7 of 8: `flatKernel_hasSum_genFun`

Split from `QOU.Transcendental.MassTheory.QWalkHeatKernel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QWalkHeatKernel.lean`.

Archimedean step: T2 flatKernel_hasSum_genFun
-/

set_option autoImplicit false
open scoped Nat
namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-- The flat generating function: `Σ_n P_t^{flat}(n) zⁿ = exp(t (z + z⁻¹ − 2))`. -/
theorem flatKernel_hasSum_genFun (t z : ℝ) (hz : z ≠ 0) :
    HasSum (fun n : ℤ => flatKernel t n * z ^ n) (Real.exp (t * (z + z⁻¹ - 2))) := by
  have h := qWalkKernel_hasSum_genFun 1 t z one_ne_zero hz
  simp only [one_mul, inv_one, qTwo, Ring.inverse_eq_inv'] at h
  rw [show (1 : ℝ) + 1 = 2 by norm_num] at h
  exact h

end QOU.Transcendental.MassTheory.QWalkHeatKernel
