import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.DifferentiableToFun

/-!
# `KhesinHelicityR3`, step 15 of 25: `differentiable_invFun`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 differentiable_invFun
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
namespace VolDiffeo
variable (φ : VolDiffeo)

theorem differentiable_invFun : Differentiable ℝ φ.invFun :=
  φ.contDiff_invFun.differentiable (by norm_num)

end VolDiffeo
end QOU.FluidDynamics.KhesinHelicityR3
