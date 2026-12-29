import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.ContinuousPrismIsoSymm
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 12 of 13: `isPL_prismIso_track`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isPL_prismIso_track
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


/-- **The track of the prism isotopy is PL.** -/
theorem isPL_prismIso_track (m : E) :
    IsPL ℝ (fun p : ℝ × E => prismIso hr hv m (clamp01 p.1) p.2) := by
  have hpush : IsPL ℝ (prismPush hr hv) := by
    have := isPL_push_polySet (prismr_pos hr) (((0 : ℝ), v) : ℝ × E) (φ := prismφ φ)
    convert this using 1
    all_goals first | rfl | (funext p; rfl) | (ext p <;> rfl) | simp [prismPush] | skip
  have hin : IsPL ℝ (fun p : ℝ × E => (((clamp01 p.1 : unitInterval) : ℝ) - 1, p.2 - m)) :=
    (IsPL.clamp01.comp (IsPL.fst ℝ) |>.sub (IsPL.const ℝ 1)).prodMk
      ((IsPL.snd ℝ).sub (IsPL.const ℝ m))
  have h := (IsPL.const ℝ m).add ((IsPL.snd ℝ).comp (hpush.comp hin))
  convert h using 1
  first | rfl | (funext p; rfl) | (funext p; simp [prismIso])

end Prism

/-- The track property used for PL isotopies. -/
def HasPLTrack (H : unitInterval → E ≃ₜ E) : Prop := IsPL ℝ fun p : ℝ × E => H (clamp01 p.1) p.2


end QOU.MathlibExt.PL
