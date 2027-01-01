import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `hasDerivAt_flat`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `hasDerivAt_flat`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_flat {p : E4} {x : ℝ → E4} {x' : E4} {t : ℝ} (h : HasDerivAt x x' t) (h0 : 1 - dot4 p (x t) ≠ 0) :
    HasDerivAt (fun s => flat p (x s)) (dflat p (x t) x') t := by
  have h1 : HasDerivAt (fun s => dot4 p (x s)) (dot4 p x') t :=
    (hasDerivAt_dot4 (hasDerivAt_const t p) h).congr_deriv (by simp [dot4])
  refine (((h1.const_sub 1).inv h0).smul (h.sub (h1.smul_const p))).congr_deriv ?_
  ext i
  simp only [dflat, flat, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, Pi.inv_apply, Pi.sub_apply]
  field_simp
  ring

end QOU.FluidDynamics.S3
