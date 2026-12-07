import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.HasFDerivAtDot

/-!
# `KhesinHelicityR3`, step 2 of 25: `fderiv_dot_apply`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 fderiv_dot_apply
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

theorem fderiv_dot_apply {F G : E3 → E3} {y : E3} (hF : DifferentiableAt ℝ F y)
    (hG : DifferentiableAt ℝ G y) (u : E3) :
    fderiv ℝ (fun z => F z ⬝ᵥ G z) y u =
      fderiv ℝ F y u ⬝ᵥ G y + F y ⬝ᵥ fderiv ℝ G y u := by
  rw [(hasFDerivAt_dot hF.hasFDerivAt hG.hasFDerivAt).fderiv]
  simp only [ContinuousLinearMap.coe_sum', Finset.sum_apply, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.smul_apply, ContinuousLinearMap.coe_comp', Function.comp_apply,
    ContinuousLinearMap.proj_apply, smul_eq_mul, dotProduct, Finset.sum_add_distrib]
  rw [add_comm]
  congr 1; all_goals exact Finset.sum_congr rfl fun i _ => mul_comm _ _

end QOU.FluidDynamics.KhesinHelicityR3
