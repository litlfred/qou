import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.EArcIm

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `eArc_zero`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex

lemma eArc_zero : eArc 0 = 1 := by simp [eArc]

end KZHolonomy
