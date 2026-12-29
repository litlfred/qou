import QOU.Transcendental.MathlibExt.KhesinClosed.RingDegree.ExistsTransversalBound

/-!
# The linking integral of a small ring on a surface around a point of a curve: `ring_eq`

One step towards `gaussInt_ring`; see `RingDegree.lean`.

Archimedean step: T2 ring_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma ring_eq (z : ℂ) (r s : ℝ) :
    ring z r s = z + ⟨r * cos (2 * π * s), r * sin (2 * π * s)⟩ := by
  rw [ring, Circle.coe_exp]
  refine congrArg _ (Complex.ext ?_ ?_)
  · rw [Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]
  · rw [Complex.im_ofReal_mul, Complex.exp_ofReal_mul_I_im]

end MathlibExt.KhesinClosed
