import QOU.Transcendental.BraidKnotOctonion.PLPrismPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 2 of 13: `gauge_prism_dir`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauge_prism_dir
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

lemma gauge_prism_dir : gauge (polySet (prismφ φ) (prismr r)) ((0 : ℝ), v) < 1 := by
  rw [gauge_prism hr, abs_zero, max_eq_right (gauge_nonneg _)]
  exact hv

/-- The push of the prism, a homeomorphism of `ℝ × E`. -/
noncomputable def prismPush : ℝ × E ≃ₜ ℝ × E :=
  pushHomeomorph convex_polySet (polySet_mem_nhds (prismr_pos hr)) (gauge_prism_dir hr hv)


end Prism
end QOU.MathlibExt.PL
