import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.ContinuousEArcPrime

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `eArc_re`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex

lemma eArc_re (t : ℝ) : (eArc t).re = Real.cos (Real.pi * t) := by
  simp only [eArc, add_re, mul_re, ofReal_re, ofReal_im, I_re, I_im]; ring

end KZHolonomy
