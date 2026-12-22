import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.DFormEqCurlDotCross

/-!
# `KhesinHelicityR3`: `fderiv_dot_symm_of_curl_eq_zero`

A field with zero curl has a symmetric derivative. The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 fderiv_dot_symm_of_curl_eq_zero
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- Where `curl B = 0`, the derivative of `B` is a symmetric bilinear form. -/
theorem fderiv_dot_symm_of_curl_eq_zero {B : E3 → E3} {y : E3} (hB : DifferentiableAt ℝ B y)
    (hc : curl B y = 0) (u v : E3) : fderiv ℝ B y u ⬝ᵥ v = fderiv ℝ B y v ⬝ᵥ u := by
  have h := dForm_eq_curl_dot_cross hB u v
  rw [hc, dForm_of_differentiableAt hB, zero_dotProduct] at h
  exact sub_eq_zero.mp h

end QOU.FluidDynamics.KhesinHelicityR3
