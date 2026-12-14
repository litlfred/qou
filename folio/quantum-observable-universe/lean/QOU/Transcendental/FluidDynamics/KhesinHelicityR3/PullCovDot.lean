import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.DFormEqCurlDotCross

/-!
# `KhesinHelicityR3`, step 7 of 25: `pullCov_dot`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 pullCov_dot
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- Pull-back of the covector field `A` along `ψ`: `(ψ^* A)(z) = (Dψ(z))ᵀ A(ψ z)`, i.e. the
vector representing the 1-form `w ↦ A(ψ z) ⬝ᵥ Dψ(z) w`. -/
noncomputable def pullCov (ψ A : E3 → E3) (z : E3) : E3 :=
  fun k => A (ψ z) ⬝ᵥ fderiv ℝ ψ z (e k)

theorem pullCov_dot (ψ A : E3 → E3) (z w : E3) :
    pullCov ψ A z ⬝ᵥ w = A (ψ z) ⬝ᵥ fderiv ℝ ψ z w := by
  conv_rhs => rw [eq_sum_e w]
  simp only [map_sum, map_smul, dotProduct_sum, dotProduct_smul, smul_eq_mul]
  simp only [dotProduct]
  exact Finset.sum_congr rfl fun k _ => mul_comm _ _

end QOU.FluidDynamics.KhesinHelicityR3
