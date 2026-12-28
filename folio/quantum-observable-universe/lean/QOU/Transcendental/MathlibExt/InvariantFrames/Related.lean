import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.MathlibExt.InvariantFrames.Basic
import MathlibExt.SmoothnessOrder

/-!
# Maps that preserve a parallelism preserve its structure functions

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.structureFn_related`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {N 𝔞 : Type*} [NormedAddCommGroup N] [NormedSpace ℝ N] [NormedAddCommGroup 𝔞]
  [NormedSpace ℝ 𝔞]

/-- **Maps that preserve a parallelism preserve its structure functions.** -/
theorem structureFn_related {E : N → 𝔞 →L[ℝ] N} {S : N → N} {u : N} (hS : ContDiffAt ℝ ∞ S u)
    (hE : DifferentiableAt ℝ E u) (hE' : DifferentiableAt ℝ E (S u)) (inv : (E u).IsInvertible)
    (inv' : (E (S u)).IsInvertible)
    (rel : ∀ᶠ w in 𝓝 u, ∀ ξ, E (S w) ξ = fderiv ℝ S w (E w ξ)) (ξ η : 𝔞) :
    structureFn E (S u) ξ η = structureFn E u ξ η := by
  have dS := (hS.differentiableAt (by simp)).hasFDerivAt
  have dS' : HasFDerivAt (fderiv ℝ S) (fderiv ℝ (fderiv ℝ S) u) u :=
    ((hS.fderiv_right (m := ∞) (by simp)).differentiableAt (by simp)).hasFDerivAt
  have key (ξ : 𝔞) (w : N) : fderiv ℝ E (S u) (fderiv ℝ S u w) ξ =
      fderiv ℝ (fderiv ℝ S) u w (E u ξ) + fderiv ℝ S u (fderiv ℝ E u w ξ) := by
    have h1 : HasFDerivAt (fun w => E (S w) ξ) _ u :=
      (hE'.hasFDerivAt.comp u dS).clm_apply (hasFDerivAt_const ξ u)
    have h2 := dS'.clm_apply (hE.hasFDerivAt.clm_apply (hasFDerivAt_const ξ u))
    have h3 := DFunLike.congr_fun (h1.unique (h2.congr_of_eventuallyEq (rel.mono fun w h => h ξ))) w
    simpa [add_comm] using h3
  have sym := (hS.isSymmSndFDerivAt (by
    rw [minSmoothness_of_isRCLikeNormedField]; exact two_le_infty)).eq (E u ξ) (E u η)
  obtain ⟨e, he⟩ := inv
  obtain ⟨e', he'⟩ := inv'
  have r := rel.self_of_nhds
  have h3 (v : N) : E u ((E u).inverse v) = v := by
    rw [← he, ContinuousLinearMap.inverse_equiv]; exact e.apply_symm_apply v
  have h4 (v : N) : E (S u) ((E (S u)).inverse v) = v := by
    rw [← he', ContinuousLinearMap.inverse_equiv]; exact e'.apply_symm_apply v
  have inj : Function.Injective (E (S u)) := by rw [← he']; exact e'.injective
  refine inj ?_
  rw [r (structureFn E u ξ η), structureFn, structureFn, h3, h4, r ξ, r η, key, key, map_sub, sym]
  abel

end MathlibExt.InvariantFrames
