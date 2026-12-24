import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PrismIsoOne
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 10 of 13: `continuous_prismIso`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_prismIso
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


lemma continuous_prismIso (m : E) :
    Continuous fun p : unitInterval × E => prismIso hr hv m p.1 p.2 := by
  simp only [prismIso_apply]
  exact continuous_const.add (continuous_snd.comp ((prismPush hr hv).continuous.comp
    (((continuous_subtype_val.comp continuous_fst).sub continuous_const).prodMk
      (continuous_snd.sub continuous_const))))


end Prism
end QOU.MathlibExt.PL
