import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.FderivEqJacMulVec

/-!
# `KhesinHelicityR3`, step 10 of 25: `det_jac`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 det_jac
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

theorem det_jac (ψ : E3 → E3) (y : E3) : (jac ψ y).det = (fderiv ℝ ψ y).det :=
  LinearMap.det_toMatrix' _

end QOU.FluidDynamics.KhesinHelicityR3
