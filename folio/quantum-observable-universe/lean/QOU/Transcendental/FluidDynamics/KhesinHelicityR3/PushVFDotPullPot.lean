import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.CurlPullPot

/-!
# `KhesinHelicityR3`, step 21 of 25: `pushVF_dot_pullPot`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 pushVF_dot_pullPot
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
namespace VolDiffeo
variable (φ : VolDiffeo)

/-- The helicity integrand is transported: `(φ_* ξ ⬝ᵥ (φ⁻¹)^* A)(y) = (ξ ⬝ᵥ A)(φ⁻¹ y)`. -/
theorem pushVF_dot_pullPot (ξ A : E3 → E3) (y : E3) :
    φ.pushVF ξ y ⬝ᵥ φ.pullPot A y = ξ (φ.invFun y) ⬝ᵥ A (φ.invFun y) := by
  rw [dotProduct_comm, pullPot, pullCov_dot, pushVF, dotProduct_comm]
  have h := congrArg (fun L => L (ξ (φ.invFun y))) (φ.inv_comp (φ.invFun y))
  simp only [ContinuousLinearMap.coe_comp', Function.comp_apply, φ.right_inv,
    ContinuousLinearMap.id_apply] at h
  rw [h]

end VolDiffeo

end QOU.FluidDynamics.KhesinHelicityR3
