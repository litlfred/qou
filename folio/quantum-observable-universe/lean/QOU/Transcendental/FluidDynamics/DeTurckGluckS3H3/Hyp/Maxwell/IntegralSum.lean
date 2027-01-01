import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `integral_sum`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `integral_sum`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The divergence theorem on `H³` for a field with a singularity at `1`. -/
lemma integral_sum {F F' : Fin 3 → H3 → E} (hF : ∀ a, ContinuousOn (F a) {1}ᶜ) (hF' : ∀ a, ContinuousOn (F' a) {1}ᶜ)
    (hd : ∀ a x, x ≠ 1 → HasDerivAt (fun s => F a (flow a s * x)) (F' a x) 0) (hs : ∀ a, HasCompactSupport (F a))
    (hi : Integrable (fun x => ∑ a, F' a x) vol) {v₀ : E}
    (hv : Tendsto (fun x => (flux x)⁻¹ • ∑ a, hy x a • F a x) (𝓝[≠] 1) (𝓝 v₀)) : ∫ x, ∑ a, F' a x ∂vol = -v₀ :=
  integral_sum_flow flows isCut (vol_singleton 1) hF hF' hd hs hi hv

end general

end QOU.FluidDynamics.H3
