import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.Det3SmulEq

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `hasDerivAt_ellipse`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 hasDerivAt_ellipse
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The ellipse around `x` with the half axes `r p` and `r q`. -/
noncomputable def ellipse (x p q : E3) (r s : ℝ) : E3 :=
  x + r • (cos (2 * π * s) • p + sin (2 * π * s) • q)

lemma hasDerivAt_ellipse (x p q : E3) (r s : ℝ) : HasDerivAt (ellipse x p q r)
    ((2 * π * r) • (-sin (2 * π * s) • p + cos (2 * π * s) • q)) s := by
  have h0 : HasDerivAt (fun s : ℝ => 2 * π * s) (2 * π) s := by
    simpa using (hasDerivAt_id s).const_mul (2 * π)
  have h1 := (((h0.cos.smul_const p).add (h0.sin.smul_const q)).const_smul r).const_add x
  refine h1.congr_deriv ?_
  module

end MathlibExt.KhesinClosed
