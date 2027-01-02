import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation

/-!
# The linking integral in hyperbolic 3-space: `integral_deriv_closed`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `integral_deriv_closed`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- The integral of a derivative along a closed curve vanishes. -/
lemma integral_deriv_closed {a : ℝ} {x : ℝ → Fin 3 → ℝ} (h : MathlibExt.GaussLinking.ClosedCurve a x) {F F' : ℝ → ℝ}
    (hF : ContinuousOn F (Icc 0 a)) (h0 : F a = F 0) (hd : ∀ s ∈ Ioo 0 a, HasDerivAt x (deriv x s) s → HasDerivAt F (F' s) s)
    (hi : Integrable F' (volume.restrict (Ioc 0 a))) : ∫ s in Ioc 0 a, F' s = 0 := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  rw [← intervalIntegral.integral_of_le h.nonneg, integral_eq_of_hasDerivAt_off_countable_of_le F F' h.nonneg hC hF
    (fun s hs => hd s hs.1 (hB s hs).1.hasDerivAt) ((intervalIntegrable_iff_integrableOn_Ioc_of_le h.nonneg).2 hi), h0, sub_self]

end QOU.FluidDynamics.H3
