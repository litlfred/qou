import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `integral_sum`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `integral_sum`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The divergence theorem on `S³` for a field with a singularity at `1`. -/
lemma integral_sum {F F' : Fin 3 → S3 → E} (hF : ∀ a, ContinuousOn (F a) {1}ᶜ) (hF' : ∀ a, ContinuousOn (F' a) {1}ᶜ)
    (hd : ∀ a z, z ≠ 1 → HasDerivAt (fun s => F a (flow a s * z)) (F' a z) 0) (hi : Integrable (fun z => ∑ a, F' a z) vol) {v₀ : E}
    (hv : Tendsto (fun z => (flux z)⁻¹ • ∑ a, -im z a • F a z) (𝓝[≠] 1) (𝓝 v₀)) : ∫ z, ∑ a, F' a z ∂vol = -v₀ :=
  integral_sum_flow flows isCut (vol_singleton 1) hF hF' hd (fun _ => HasCompactSupport.of_compactSpace _) hi hv

end general

end QOU.FluidDynamics.S3
