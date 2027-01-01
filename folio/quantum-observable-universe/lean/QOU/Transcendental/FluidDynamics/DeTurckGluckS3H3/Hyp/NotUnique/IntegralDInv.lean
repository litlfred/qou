import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.HasFlowInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.IsCompactTsupportInv

/-!
# The four properties do not determine the operator on `H³`: `integral_D_inv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `integral_D_inv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The integral of a derivative along a flow from the right. -/
lemma integral_D_inv {f : H3 → ℝ} (h : CDiff 1 f) (hs : HasCompactSupport f) (a : Fin 3) : ∫ x, D f x⁻¹ (bas a) ∂vol = 0 := by
  have := integral_flow (μ := vol) flows (hasFlow_inv h) (isCompact_tsupport_inv hs) a
  rwa [integral_neg, neg_eq_zero] at this

end QOU.FluidDynamics.H3
