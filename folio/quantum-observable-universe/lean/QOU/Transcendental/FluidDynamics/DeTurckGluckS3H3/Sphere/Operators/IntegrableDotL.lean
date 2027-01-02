import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.AesmOfContinuousOn
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `integrable_dotL`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `integrable_dotL`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma integrable_dotL {f : ℝ → ℝ} (hf : ContinuousOn (fun z => f (re z)) {1}ᶜ) {C : ℝ}
    (h : ∀ z, z ≠ 1 → z ≠ opp → |f (re z)| * ‖im z‖ * ‖im z‖ ^ 2 ≤ C) : Integrable (dotL f) vol := by
  refine integrable_of_bound (C := C) (aesm_of_continuousOn (hf.smul ((innerSL ℝ).continuous.comp continuous_im).continuousOn))
    fun z h1 h2 => ?_
  rw [dotL, norm_smul, innerSL_apply_norm, Real.norm_eq_abs]
  exact h z h1 h2

end S3

end QOU.FluidDynamics
