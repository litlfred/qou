import QOU.Transcendental.MathlibExt.KhesinClosed.RingDegree.RingEq

/-!
# The linking integral of a small ring on a surface around a point of a curve: `ellipse_eq`

One step towards `gaussInt_ring`; see `RingDegree.lean`.

Archimedean step: T2 ellipse_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma ellipse_eq (L : ℂ →L[ℝ] E3) (x : E3) (z : ℂ) (r s : ℝ) :
    ellipse x (L 1) (L Complex.I) r s = x + L (ring z r s - z) := by
  have h1 : ring z r s - z = (r * cos (2 * π * s) : ℝ) • (1 : ℂ) +
      (r * sin (2 * π * s) : ℝ) • Complex.I := by
    rw [ring_eq, add_sub_cancel_left]
    refine Complex.ext ?_ ?_
    · rw [Complex.add_re, Complex.smul_re, Complex.smul_re, Complex.one_re, Complex.I_re]; simp
    · rw [Complex.add_im, Complex.smul_im, Complex.smul_im, Complex.one_im, Complex.I_im]; simp
  rw [h1, map_add, map_smul, map_smul, ellipse]
  module

end MathlibExt.KhesinClosed
