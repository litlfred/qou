import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.JacMulJac

/-!
# `KhesinHelicityR3`, step 19 of 25: `adjugate_jac_invFun`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 adjugate_jac_invFun
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
namespace VolDiffeo
variable (φ : VolDiffeo)

theorem adjugate_jac_invFun (y : E3) :
    (jac φ.invFun y).adjugate = jac φ.toFun (φ.invFun y) := by
  have h := φ.jac_mul_jac y
  have hdet : (jac φ.invFun y).det = 1 := by
    have := congrArg Matrix.det h
    rwa [Matrix.det_mul, Matrix.det_one, det_jac, φ.det_one, one_mul] at this
  rw [← Matrix.inv_eq_left_inv h, Matrix.inv_def, hdet]
  simp

end VolDiffeo
end QOU.FluidDynamics.KhesinHelicityR3
