import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: `ae_reg`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

Archimedean step: T2 `ae_reg`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

namespace Closed4

variable {a : ℝ} {x : ℝ → E4} (h : Closed4 a x)

include h

lemma ae_reg : ∃ B : ℝ, ∀ᵐ s ∂volume.restrict (Ioc 0 a), HasDerivAt x (deriv x s) s ∧ ‖deriv x s‖ ≤ B := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨B, ?_⟩
  filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae
    (measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton a)).measure_zero volume))] with s h1 h2
  obtain ⟨h3, h4⟩ := hB s ⟨⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩
  exact ⟨h3.hasDerivAt, h4⟩

end Closed4

end QOU.FluidDynamics.S3
