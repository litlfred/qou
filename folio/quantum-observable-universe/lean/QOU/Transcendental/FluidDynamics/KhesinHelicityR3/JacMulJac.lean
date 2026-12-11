import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.CompInv

/-!
# `KhesinHelicityR3`, step 18 of 25: `jac_mul_jac`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 jac_mul_jac
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
namespace VolDiffeo
variable (φ : VolDiffeo)

/-- The push-forward `φ_* ξ = (Dφ · ξ) ∘ φ⁻¹` of a vector field. -/
noncomputable def pushVF (ξ : E3 → E3) (y : E3) : E3 :=
  fderiv ℝ φ.toFun (φ.invFun y) (ξ (φ.invFun y))

/-- The transported potential `(φ⁻¹)^* A`. -/
noncomputable def pullPot (A : E3 → E3) : E3 → E3 := pullCov φ.invFun A

theorem jac_mul_jac (y : E3) : jac φ.toFun (φ.invFun y) * jac φ.invFun y = 1 := by
  unfold jac
  rw [← LinearMap.toMatrix'_comp, ← ContinuousLinearMap.toLinearMap_comp, φ.comp_inv y,
    ContinuousLinearMap.coe_id, LinearMap.toMatrix'_id]

end VolDiffeo
end QOU.FluidDynamics.KhesinHelicityR3
