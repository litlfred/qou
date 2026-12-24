import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.EArcRe

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `eArc_im`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex

lemma eArc_im (t : ℝ) : (eArc t).im = Real.sin (Real.pi * t) := by
  simp only [eArc, add_im, mul_im, ofReal_re, ofReal_im, I_re, I_im]; ring

end KZHolonomy
