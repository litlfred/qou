import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs

/-!
# The degree integral of a map of a torus is a homotopy invariant: `ae_reg`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `ae_reg`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

namespace TorusLoop

variable {a : ℝ} {x : ℝ → E} (h : TorusLoop a x)

include h

lemma ae_reg : ∃ B : ℝ, ∀ᵐ s ∂volume.restrict (Ioc 0 a), HasDerivAt x (deriv x s) s ∧ ‖deriv x s‖ ≤ B := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨B, ?_⟩
  filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae
    (measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton a)).measure_zero volume))] with s h1 h2
  obtain ⟨h3, h4⟩ := hB s ⟨⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩
  exact ⟨h3.hasDerivAt, h4⟩

end TorusLoop

end QOU.TripleLinking
