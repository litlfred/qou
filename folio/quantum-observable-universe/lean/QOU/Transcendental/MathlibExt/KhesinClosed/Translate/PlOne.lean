import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.PlApply

/-!
# The two ways to write the linking number: `pl_one`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 pl_one
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma pl_one : pl 1 = EuclideanSpace.single 0 1 := by
  rw [pl_apply]; ext i; fin_cases i <;> simp

end

end MathlibExt.KhesinClosed
