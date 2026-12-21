import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PrismIsoZero
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 9 of 13: `prismIso_one`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 prismIso_one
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


lemma prismIso_one (m : E) (x : E) : prismIso hr hv m 1 x = m + push (polySet φ r) v (x - m) := by
  rw [prismIso_apply, prismPush_apply]
  simp only [Set.Icc.coe_one, sub_self, push, pushCoef]
  rw [gauge_prism hr, abs_zero, max_eq_right (gauge_nonneg _)]


end Prism
end QOU.MathlibExt.PL
