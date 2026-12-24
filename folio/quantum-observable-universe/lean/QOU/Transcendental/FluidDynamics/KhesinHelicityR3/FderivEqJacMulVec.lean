import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.DFormPullCov

/-!
# `KhesinHelicityR3`, step 9 of 25: `fderiv_eq_jac_mulVec`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 fderiv_eq_jac_mulVec
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- The Jacobian matrix `(Dψ(y))ᵢⱼ = ∂ⱼψᵢ`. -/
noncomputable def jac (ψ : E3 → E3) (y : E3) : Matrix (Fin 3) (Fin 3) ℝ :=
  LinearMap.toMatrix' (fderiv ℝ ψ y : E3 →ₗ[ℝ] E3)

theorem fderiv_eq_jac_mulVec (ψ : E3 → E3) (y u : E3) : fderiv ℝ ψ y u = jac ψ y *ᵥ u :=
  (LinearMap.toMatrix'_mulVec _ u).symm

end QOU.FluidDynamics.KhesinHelicityR3
