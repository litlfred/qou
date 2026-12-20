import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `hasDerivAt_eArc`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex

lemma hasDerivAt_eArc (t : ℝ) : HasDerivAt eArc (eArc' t) t := by
  have hc : HasDerivAt (fun s : ℝ => Real.cos (Real.pi * s)) (-(Real.sin (Real.pi * t) * Real.pi)) t := by
    simpa using ((hasDerivAt_id t).const_mul Real.pi).cos
  have hs : HasDerivAt (fun s : ℝ => Real.sin (Real.pi * s)) (Real.cos (Real.pi * t) * Real.pi) t := by
    simpa using ((hasDerivAt_id t).const_mul Real.pi).sin
  exact hc.ofReal_comp.add (hs.ofReal_comp.mul_const I)

end KZHolonomy
