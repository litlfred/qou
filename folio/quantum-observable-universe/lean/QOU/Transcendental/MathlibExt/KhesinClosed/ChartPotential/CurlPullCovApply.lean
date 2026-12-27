import QOU.Transcendental.MathlibExt.KhesinClosed.ChartPotential.CurlToR3
import QOU.Transcendental.MathlibExt.KhesinClosed.Det3Map

/-!
# A potential of the field in a small chart: `curl_pullCov_apply`

One step towards `exists_chart_potential`; see `ChartPotential.lean`.

Archimedean step: T1 curl_pullCov_apply
-/

set_option autoImplicit false
open MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

/-- If the derivative of `ψ` at `y` sends `v` to the curl of `A` at `ψ y`, then the curl of the
field pulled back by `ψ` is `det (Dψ(y)) • v` at `y`. -/
lemma curl_pullCov_apply {ψ A : R3 → R3} {y v : R3} (hψ : ContDiffAt ℝ 2 ψ y)
    (hA : DifferentiableAt ℝ A (ψ y)) (hv : fderiv ℝ ψ y v = curl A (ψ y)) :
    curl (pullCov ψ A) y = (fderiv ℝ ψ y).det • v := by
  have key : ∀ u w : R3, dForm (pullCov ψ A) y u w = (fderiv ℝ ψ y).det * det3 v u w :=
    fun u w => by
      rw [dForm_pullCov hψ hA, dForm_eq_curl_dot_cross hA, ← hv]
      exact det3_map (fderiv ℝ ψ y : R3 →ₗ[ℝ] R3) v u w
  ext i
  fin_cases i <;> simp [curl, key, det3_expand, e]

end MathlibExt.KhesinClosed
