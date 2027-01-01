import QOU.Transcendental.MathlibExt.InvariantFrames.Basic

/-!
# The structure functions of a smooth parallelism are smooth

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.contDiffAt_structureFn`
-/

namespace MathlibExt.InvariantFrames

open scoped ContDiff

/-- **The structure functions of a smooth parallelism are smooth.** -/
theorem contDiffAt_structureFn {N 𝔞 : Type*} [NormedAddCommGroup N] [NormedSpace ℝ N]
    [NormedAddCommGroup 𝔞] [NormedSpace ℝ 𝔞] [CompleteSpace 𝔞] {E : N → 𝔞 →L[ℝ] N} {u : N}
    (hE : ContDiffAt ℝ ∞ E u) (inv : (E u).IsInvertible) (ξ η : 𝔞) :
    ContDiffAt ℝ ∞ (fun w => structureFn E w ξ η) u := by
  obtain ⟨e, he⟩ := inv
  have h1 : ContDiffAt ℝ ∞ ContinuousLinearMap.inverse (E u) := he ▸ contDiffAt_map_inverse e
  have h2 (η ζ : 𝔞) : ContDiffAt ℝ ∞ (fun w => fderiv ℝ E w (E w η) ζ) u :=
    ((hE.fderiv_right (m := ∞) (by simp)).clm_apply (hE.clm_apply contDiffAt_const)).clm_apply
      contDiffAt_const
  exact (h1.comp u hE).clm_apply ((h2 ξ η).sub (h2 η ξ))

end MathlibExt.InvariantFrames
