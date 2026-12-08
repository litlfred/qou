import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.InvComp

/-!
# `KhesinHelicityR3`, step 17 of 25: `comp_inv`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 comp_inv
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
namespace VolDiffeo
variable (φ : VolDiffeo)

theorem comp_inv (y : E3) :
    (fderiv ℝ φ.toFun (φ.invFun y)).comp (fderiv ℝ φ.invFun y) = ContinuousLinearMap.id ℝ E3 := by
  rw [← fderiv_comp y (φ.differentiable_toFun _) (φ.differentiable_invFun _),
    show φ.toFun ∘ φ.invFun = id from funext φ.right_inv, fderiv_id]

end VolDiffeo
end QOU.FluidDynamics.KhesinHelicityR3
