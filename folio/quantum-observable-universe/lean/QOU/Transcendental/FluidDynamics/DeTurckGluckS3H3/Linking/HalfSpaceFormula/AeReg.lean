import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation

/-!
# The linking integral in hyperbolic 3-space: `ae_reg`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `ae_reg`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- Almost every parameter is regular. -/
lemma ae_reg {a : ℝ} {x : ℝ → Fin 3 → ℝ} (h : MathlibExt.GaussLinking.ClosedCurve a x) :
    ∃ B : ℝ, ∀ᵐ s ∂volume.restrict (Ioc 0 a), HasDerivAt x (deriv x s) s ∧ ‖deriv x s‖ ≤ B := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨B, ?_⟩
  filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae
    (measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton a)).measure_zero volume))] with s h1 h2
  obtain ⟨h3, h4⟩ := hB s ⟨⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩
  exact ⟨h3.hasDerivAt, h4⟩

end QOU.FluidDynamics.H3
