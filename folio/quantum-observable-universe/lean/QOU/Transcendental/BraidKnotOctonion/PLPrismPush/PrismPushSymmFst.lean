import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PrismPushFst
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.IsPLPushPolySet
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 5 of 13: `prismPush_symm_fst`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 prismPush_symm_fst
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


lemma prismPush_symm_fst (p : ℝ × E) : ((prismPush hr hv).symm p).1 = p.1 := by
  conv_rhs => rw [← (prismPush hr hv).apply_symm_apply p]
  rw [prismPush_fst]

/-- The slice of the prism push at height `τ`. -/
noncomputable def prismSlice (τ : ℝ) : E ≃ₜ E where
  toFun y := (prismPush hr hv (τ, y)).2
  invFun y := ((prismPush hr hv).symm (τ, y)).2
  left_inv y := by
    have e : (τ, (prismPush hr hv (τ, y)).2) = prismPush hr hv (τ, y) :=
      Prod.ext (prismPush_fst hr hv (τ, y)).symm rfl
    simp only
    rw [e, Homeomorph.symm_apply_apply]
  right_inv y := by
    have e : (τ, ((prismPush hr hv).symm (τ, y)).2) = (prismPush hr hv).symm (τ, y) :=
      Prod.ext (prismPush_symm_fst hr hv (τ, y)).symm rfl
    simp only
    rw [e, Homeomorph.apply_symm_apply]
  continuous_toFun := continuous_snd.comp ((prismPush hr hv).continuous.comp
    (continuous_const.prodMk continuous_id))
  continuous_invFun := continuous_snd.comp ((prismPush hr hv).symm.continuous.comp
    (continuous_const.prodMk continuous_id))

/-- **The prism isotopy** around `m`: at time `s`, the slice at height `s - 1`. -/
noncomputable def prismIso (m : E) (s : unitInterval) : E ≃ₜ E :=
  (Homeomorph.subRight m).trans ((prismSlice hr hv ((s : ℝ) - 1)).trans (Homeomorph.addLeft m))


end Prism
end QOU.MathlibExt.PL
