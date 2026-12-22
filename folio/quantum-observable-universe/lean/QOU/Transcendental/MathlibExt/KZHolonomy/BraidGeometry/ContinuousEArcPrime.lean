import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.HasDerivAtEArc

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `continuous_eArc'`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex

lemma continuous_eArc' : Continuous eArc' := by unfold eArc'; fun_prop

end KZHolonomy
