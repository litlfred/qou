import QOU.Transcendental.MassTheory.QWalkHeatKernel.HasSumBesselGenFun

/-!
# `QWalkHeatKernel`, step 5 of 8: `qWalkKernel_hasSum_genFun`

Split from `QOU.Transcendental.MassTheory.QWalkHeatKernel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QWalkHeatKernel.lean`.

Archimedean step: T2 qWalkKernel_hasSum_genFun
-/

set_option autoImplicit false
open scoped Nat
namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-- **Generating function of the q-walk kernel.** For `q, z ≠ 0`:
`Σ_{n ∈ ℤ} P_t(n) zⁿ = exp(t (q z + q⁻¹ z⁻¹ − [2]_q))`. -/
theorem qWalkKernel_hasSum_genFun (q t z : ℝ) (hq : q ≠ 0) (hz : z ≠ 0) :
    HasSum (fun n : ℤ => qWalkKernel q t n * z ^ n)
      (Real.exp (t * (q * z + q⁻¹ * z⁻¹ - qTwo q))) := by
  have h := (hasSum_bessel_genFun q t z hq hz).mul_left (Real.exp (-(qTwo q * t)))
  rw [← Real.exp_add, show -(qTwo q * t) + t * (q * z + q⁻¹ * z⁻¹)
      = t * (q * z + q⁻¹ * z⁻¹ - qTwo q) by ring] at h
  refine h.congr_fun fun n => ?_
  unfold qWalkKernel; ring

end QOU.Transcendental.MassTheory.QWalkHeatKernel
