import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.DifferentiableInvFun

/-!
# `KhesinHelicityR3`, step 16 of 25: `inv_comp`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 inv_comp
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
namespace VolDiffeo
variable (φ : VolDiffeo)

theorem inv_comp (x : E3) :
    (fderiv ℝ φ.invFun (φ.toFun x)).comp (fderiv ℝ φ.toFun x) = ContinuousLinearMap.id ℝ E3 := by
  rw [← fderiv_comp x (φ.differentiable_invFun _) (φ.differentiable_toFun _),
    show φ.invFun ∘ φ.toFun = id from funext φ.left_inv, fderiv_id]

end VolDiffeo
end QOU.FluidDynamics.KhesinHelicityR3
