import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PrismPushSymmFst
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 8 of 15: `prismIso_apply`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 prismIso_apply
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

lemma prismIso_apply (m : E) (s : unitInterval) (x : E) :
    prismIso hr hv m s x = m + (prismPush hr hv ((s : ℝ) - 1, x - m)).2 := rfl
end Prism
end QOU.MathlibExt.PL
