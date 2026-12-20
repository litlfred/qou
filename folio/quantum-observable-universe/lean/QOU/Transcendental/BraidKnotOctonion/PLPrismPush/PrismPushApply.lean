import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.GaugePrismDir
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 5 of 15: `prismPush_apply`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 prismPush_apply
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

/-- The push of the prism, a homeomorphism of `ℝ × E`. -/
noncomputable def prismPush : ℝ × E ≃ₜ ℝ × E :=
  pushHomeomorph convex_polySet (polySet_mem_nhds (prismr_pos hr)) (gauge_prism_dir hr hv)

lemma prismPush_apply (τ : ℝ) (y : E) : prismPush hr hv (τ, y) =
    (τ, y + pushCoef (polySet (prismφ φ) (prismr r)) (τ, y) • v) := by
  simp [prismPush, pushHomeomorph_apply, push]
end Prism
end QOU.MathlibExt.PL
