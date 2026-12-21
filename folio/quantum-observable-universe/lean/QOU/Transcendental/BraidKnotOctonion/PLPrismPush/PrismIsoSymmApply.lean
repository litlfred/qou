import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PrismIsoApply
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 7 of 13: `prismIso_symm_apply`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 prismIso_symm_apply
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}

section Prism

variable [FiniteDimensional ℝ E]
variable (hr : ∀ i, 0 < r i) {v : E} (hv : gauge (polySet φ r) v < 1)
include hr hv


lemma prismIso_symm_apply (m : E) (s : unitInterval) (y : E) :
    (prismIso hr hv m s).symm y = m + ((prismPush hr hv).symm ((s : ℝ) - 1, y - m)).2 := by
  simp [prismIso, prismSlice, Homeomorph.addLeft_symm, add_comm, ← sub_eq_add_neg]


end Prism
end QOU.MathlibExt.PL
