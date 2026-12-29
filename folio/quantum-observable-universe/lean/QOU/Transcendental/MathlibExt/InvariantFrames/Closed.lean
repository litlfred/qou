import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.MathlibExt.InvariantFrames.Basic
import MathlibExt.SmoothnessOrder

/-!
# The algebra of a point is closed under the bracket

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.FrameSystem.structureFn_mem`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {N 𝔞 : Type*} [NormedAddCommGroup N] [NormedSpace ℝ N] [NormedAddCommGroup 𝔞]
  [NormedSpace ℝ 𝔞] {E : N → 𝔞 →L[ℝ] N} {𝓕 : Set N} {I : Set (N → ℝ)}

/-- **The algebra of a point is closed under the bracket.** -/
theorem FrameSystem.structureFn_mem (S : FrameSystem E 𝓕 I) {u : N} (hu : u ∈ 𝓕) {ξ η : 𝔞}
    (hξ : ξ ∈ stab E I u) (hη : η ∈ stab E I u) : structureFn E u ξ η ∈ stab E I u := by
  intro φ hφ
  obtain ⟨e, he⟩ := S.inv u hu
  have hn := S.isOpen.mem_nhds hu
  have dE := ((S.frame.contDiffAt hn).differentiableAt (by simp)).hasFDerivAt
  have hφ2 := (S.smooth φ hφ).contDiffAt hn
  have dφ : HasFDerivAt (fderiv ℝ φ) (fderiv ℝ (fderiv ℝ φ) u) u :=
    ((hφ2.fderiv_right (m := ∞) (by simp)).differentiableAt (by simp)).hasFDerivAt
  have key (ξ η : 𝔞) (hξ : ξ ∈ stab E I u) :
      fderiv ℝ (fderiv ℝ φ) u (E u ξ) (E u η) + fderiv ℝ φ u (fderiv ℝ E u (E u ξ) η) = 0 := by
    have h1 := hξ _ (S.deriv φ hφ η)
    have h2 := dφ.clm_apply (dE.clm_apply (hasFDerivAt_const η u))
    rw [h2.fderiv] at h1
    simpa [add_comm] using h1
  have sym := (hφ2.isSymmSndFDerivAt (by
      rw [minSmoothness_of_isRCLikeNormedField]; exact two_le_infty)).eq (E u ξ) (E u η)
  have k1 := key ξ η hξ
  have k2 := key η ξ hη
  have h3 (v : N) : E u ((E u).inverse v) = v := by
    rw [← he, ContinuousLinearMap.inverse_equiv]; exact e.apply_symm_apply v
  rw [structureFn, h3, map_sub]
  linear_combination k1 - k2 - sym

end MathlibExt.InvariantFrames
