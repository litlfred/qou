import QOU.Transcendental.MassTheory.QWalkHeatKernel.SummableBesselTerm

/-!
# `QWalkHeatKernel`, step 4 of 8: `hasSum_bessel_genFun`

Split from `QOU.Transcendental.MassTheory.QWalkHeatKernel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QWalkHeatKernel.lean`.

Archimedean step: T2 hasSum_bessel_genFun
-/

set_option autoImplicit false
open scoped Nat
namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-! ## The generating function -/

/-- **Generating function, Bessel form.** For `q, z ≠ 0`:
`Σ_{n ∈ ℤ} qⁿ zⁿ I_{|n|}(2t) = exp(t (q z + q⁻¹ z⁻¹))`. -/
theorem hasSum_bessel_genFun (q t z : ℝ) (hq : q ≠ 0) (hz : z ≠ 0) :
    HasSum (fun n : ℤ => q ^ n * z ^ n * besselI n.natAbs t)
      (Real.exp (t * (q * z + q⁻¹ * z⁻¹))) := by
  have h := (hasSum_diag (t * q * z) (t * q⁻¹ * z⁻¹)).1
  rw [← Real.exp_add, show t * q * z + t * q⁻¹ * z⁻¹ = t * (q * z + q⁻¹ * z⁻¹) by ring] at h
  refine h.congr_fun fun n => ?_
  simp only [fibre_term q t z hq hz, besselI, tsum_mul_left]

end QOU.Transcendental.MassTheory.QWalkHeatKernel
