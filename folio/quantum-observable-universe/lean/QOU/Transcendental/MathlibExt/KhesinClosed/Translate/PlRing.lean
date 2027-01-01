import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.PlI

/-!
# The two ways to write the linking number: `pl_ring`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 pl_ring
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma pl_ring (s : ℝ) : pl (ring 0 1 s) = circ s := by
  have h : ring 0 1 s = Complex.exp ((2 * Real.pi * s : ℝ) * Complex.I) := by
    rw [ring, zero_add, Complex.ofReal_one, one_mul, Circle.coe_exp]
  rw [pl_apply, h, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, circ]

end

end MathlibExt.KhesinClosed
