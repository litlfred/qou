import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.AdjugateJacInvFun

/-!
# `KhesinHelicityR3`, step 20 of 25: `curl_pullPot`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 curl_pullPot
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
namespace VolDiffeo
variable (φ : VolDiffeo)

/-- **Transported potential.** If `curl A = ξ` then `curl ((φ⁻¹)^* A) = φ_* ξ`. -/
theorem curl_pullPot {A ξ : E3 → E3} (hA : Differentiable ℝ A) (hcurl : ∀ x, curl A x = ξ x)
    (y : E3) : curl (φ.pullPot A) y = φ.pushVF ξ y := by
  rw [pullPot, curl_pullCov (φ.contDiff_invFun.contDiffAt) (hA _), φ.adjugate_jac_invFun,
    hcurl, pushVF, fderiv_eq_jac_mulVec]

end VolDiffeo
end QOU.FluidDynamics.KhesinHelicityR3
