import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.DotMulVecCrossMulVec

/-!
# `KhesinHelicityR3`, step 13 of 25: `curl_pullCov`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 curl_pullCov
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- **Curl naturality.** For `ψ` of class `C²` and `A` differentiable,
`curl(ψ^* A)(y) = adj(Dψ(y)) · curl A(ψ y)`. -/
theorem curl_pullCov {ψ A : E3 → E3} {y : E3} (hψ : ContDiffAt ℝ 2 ψ y)
    (hA : DifferentiableAt ℝ A (ψ y)) :
    curl (pullCov ψ A) y = (jac ψ y).adjugate *ᵥ curl A (ψ y) := by
  have key : ∀ u v : E3, dForm (pullCov ψ A) y u v =
      ((jac ψ y).adjugate *ᵥ curl A (ψ y)) ⬝ᵥ (u ⨯₃ v) := fun u v => by
    rw [dForm_pullCov hψ hA, dForm_eq_curl_dot_cross hA, fderiv_eq_jac_mulVec,
      fderiv_eq_jac_mulVec, dot_mulVec_cross_mulVec]
  ext i; fin_cases i <;> simp [curl, key, cross_apply, dotProduct, Fin.sum_univ_three, e]

end QOU.FluidDynamics.KhesinHelicityR3
