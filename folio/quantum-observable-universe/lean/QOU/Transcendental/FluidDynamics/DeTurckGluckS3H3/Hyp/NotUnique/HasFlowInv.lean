import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.FlowNeg

/-!
# The four properties do not determine the operator on `H³`: `hasFlow_inv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `hasFlow_inv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The derivatives of `x ↦ V(x⁻¹)`. -/
lemma hasFlow_inv {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {V : H3 → E} (h : CDiff 1 V) :
    HasFlow flow (fun x => V x⁻¹) fun a x => -D V x⁻¹ (bas a) where
  cont := h.continuous.comp continuous_inv
  cont' a := (h.continuous_D.comp (continuous_inv.prodMk continuous_const)).neg
  deriv a x := by
    have h1 := h.hasDerivAt_mul_flow a x⁻¹
    rw [← neg_zero] at h1
    have h2 := h1.scomp (0 : ℝ) (hasDerivAt_neg (0 : ℝ))
    refine (h2.congr_deriv (by simp)).congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
    simp only [Function.comp, flow_neg, mul_inv_rev]

end QOU.FluidDynamics.H3
