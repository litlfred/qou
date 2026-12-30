import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `continuousOn_flat`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `continuousOn_flat`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma continuousOn_flat {p : E4} {x : ℝ → E4} {S : Set ℝ} (h : ContinuousOn x S) (h0 : ∀ s ∈ S, 1 - dot4 p (x s) ≠ 0) :
    ContinuousOn (fun s => flat p (x s)) S := by
  have c : ContinuousOn (fun s => dot4 p (x s)) S := continuous_dot4.comp_continuousOn (f := fun s => (p, x s)) (continuousOn_const.prodMk h)
  exact ((continuousOn_const.sub c).inv₀ h0).smul (h.sub (c.smul continuousOn_const))

end QOU.FluidDynamics.S3
