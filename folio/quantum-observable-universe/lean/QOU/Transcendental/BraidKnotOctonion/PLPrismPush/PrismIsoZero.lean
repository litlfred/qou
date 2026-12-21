import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PrismIsoSymmApply
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 8 of 13: `prismIso_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 prismIso_zero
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


lemma prismIso_zero (m : E) (x : E) : prismIso hr hv m 0 x = x := by
  rw [prismIso_apply, prismPush_apply]
  have : pushCoef (polySet (prismφ φ) (prismr r)) (((0 : unitInterval) : ℝ) - 1, x - m) = 0 := by
    apply pushCoef_of_one_le_gauge
    rw [gauge_prism hr]
    simp
  rw [this]
  simp


end Prism
end QOU.MathlibExt.PL
