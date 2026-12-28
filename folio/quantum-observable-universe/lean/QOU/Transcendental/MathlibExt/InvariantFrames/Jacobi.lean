import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Topology.Algebra.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.InvariantFrames.Basic
import MathlibExt.SmoothnessOrder

/-!
# The Jacobi identity in the algebra of a point

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. The structure functions are
invariant, so their derivatives along the algebra vanish.

Archimedean step: T3 `MathlibExt.InvariantFrames.FrameSystem.jacobi`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {N 𝔞 : Type*} [NormedAddCommGroup N] [NormedSpace ℝ N] [NormedAddCommGroup 𝔞]
  [NormedSpace ℝ 𝔞] {E : N → 𝔞 →L[ℝ] N} {𝓕 : Set N} {I : Set (N → ℝ)}

/-- **The Jacobi identity in the algebra of a point.** -/
theorem FrameSystem.jacobi [FiniteDimensional ℝ 𝔞] (S : FrameSystem E 𝓕 I) {u : N} (hu : u ∈ 𝓕)
    {ξ η ζ : 𝔞} (hξ : ξ ∈ stab E I u) (hη : η ∈ stab E I u) (hζ : ζ ∈ stab E I u) :
    structureFn E u ξ (structureFn E u η ζ) + structureFn E u η (structureFn E u ζ ξ) +
      structureFn E u ζ (structureFn E u ξ η) = 0 := by
  haveI := FiniteDimensional.complete ℝ 𝔞
  obtain ⟨e, he⟩ := S.inv u hu
  have hn := S.isOpen.mem_nhds hu
  have hE := S.frame.contDiffAt hn
  have dE := (hE.differentiableAt (by simp)).hasFDerivAt
  have hE' : ContDiffAt ℝ ∞ (fderiv ℝ E) u := hE.fderiv_right (m := ∞) (by simp)
  have dE' : HasFDerivAt (fderiv ℝ E) (fderiv ℝ (fderiv ℝ E) u) u :=
    (hE'.differentiableAt (by simp)).hasFDerivAt
  have ap {w : N} (hw : w ∈ 𝓕) (v : N) : E w ((E w).inverse v) = v := by
    obtain ⟨e, he⟩ := S.inv w hw
    rw [← he, ContinuousLinearMap.inverse_equiv]; exact e.apply_symm_apply v
  have hi : ContDiffAt ℝ ∞ (fun w => (E w).inverse) u := by
    have h1 : ContDiffAt ℝ ∞ ContinuousLinearMap.inverse (E u) := he ▸ contDiffAt_map_inverse e
    exact h1.comp u hE
  have hc (η ζ : 𝔞) : DifferentiableAt ℝ (fun w => structureFn E w η ζ) u := by
    have h2 (η ζ : 𝔞) : ContDiffAt ℝ ∞ (fun w => fderiv ℝ E w (E w η) ζ) u :=
      (hE'.clm_apply (hE.clm_apply contDiffAt_const)).clm_apply contDiffAt_const
    exact (hi.clm_apply ((h2 η ζ).sub (h2 ζ η))).differentiableAt (by simp)
  have hc0 (ξ η ζ : 𝔞) (hξ : ξ ∈ stab E I u) :
      fderiv ℝ (fun w => structureFn E w η ζ) u (E u ξ) = 0 := by
    refine (Module.forall_dual_apply_eq_zero_iff ℝ _).mp fun l₀ => ?_
    let l : 𝔞 →L[ℝ] ℝ := l₀.toContinuousLinearMap
    have h1 := hξ _ (S.bracket l η ζ)
    have h2 : HasFDerivAt (fun w => l (structureFn E w η ζ)) _ u :=
      l.hasFDerivAt.comp u (hc η ζ).hasFDerivAt
    rwa [h2.fderiv] at h1
  -- the derivative of `E c(η, ζ) = DE(E η) ζ - DE(E ζ) η` along `E ξ`
  have key (ξ η ζ : 𝔞) (hξ : ξ ∈ stab E I u) :
      fderiv ℝ E u (E u ξ) (structureFn E u η ζ) =
        fderiv ℝ (fderiv ℝ E) u (E u ξ) (E u η) ζ + fderiv ℝ E u (fderiv ℝ E u (E u ξ) η) ζ -
          (fderiv ℝ (fderiv ℝ E) u (E u ξ) (E u ζ) η +
            fderiv ℝ E u (fderiv ℝ E u (E u ξ) ζ) η) := by
    have t (η ζ : 𝔞) := (dE'.clm_apply (dE.clm_apply (hasFDerivAt_const η u))).clm_apply
      (hasFDerivAt_const ζ u)
    have h1 := (t η ζ).sub (t ζ η)
    have h2 := dE.clm_apply (hc η ζ).hasFDerivAt
    have h3 : (fun w => E w (structureFn E w η ζ)) =ᶠ[𝓝 u] fun w =>
        fderiv ℝ E w (E w η) ζ - fderiv ℝ E w (E w ζ) η := by
      filter_upwards [hn] with w hw using ap hw _
    have h4 := DFunLike.congr_fun (h2.unique (h1.congr_of_eventuallyEq h3)) (E u ξ)
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.flip_apply, ContinuousLinearMap.sub_apply, hc0 ξ η ζ hξ, map_zero,
      ContinuousLinearMap.zero_apply, zero_add] at h4
    rw [h4]; abel
  have sym (ξ η ζ : 𝔞) : fderiv ℝ (fderiv ℝ E) u (E u ξ) (E u η) ζ =
      fderiv ℝ (fderiv ℝ E) u (E u η) (E u ξ) ζ :=
    DFunLike.congr_fun ((hE.isSymmSndFDerivAt (by
      rw [minSmoothness_of_isRCLikeNormedField]; exact two_le_infty)).eq (E u ξ) (E u η)) ζ
  have ex (ξ η ζ : 𝔞) (hξ : ξ ∈ stab E I u) : E u (structureFn E u ξ (structureFn E u η ζ)) =
      fderiv ℝ E u (E u ξ) (structureFn E u η ζ) -
        (fderiv ℝ E u (fderiv ℝ E u (E u η) ζ) ξ - fderiv ℝ E u (fderiv ℝ E u (E u ζ) η) ξ) := by
    rw [structureFn, ap hu]
    congr 1
    rw [structureFn, ap hu, map_sub, ContinuousLinearMap.sub_apply]
  have inj : Function.Injective (E u) := by rw [← he]; exact e.injective
  refine inj ?_
  rw [map_add, map_add, map_zero, ex ξ η ζ hξ, ex η ζ ξ hη, ex ζ ξ η hζ, key ξ η ζ hξ, key η ζ ξ hη,
    key ζ ξ η hζ, sym ξ η ζ, sym ξ ζ η, sym η ζ ξ]
  abel

end MathlibExt.InvariantFrames
