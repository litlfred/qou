import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.PlOne

/-!
# The two ways to write the linking number: `pl_I`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 pl_I
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma pl_I : pl Complex.I = EuclideanSpace.single 1 1 := by
  rw [pl_apply]; ext i; fin_cases i <;> simp

end

end MathlibExt.KhesinClosed
