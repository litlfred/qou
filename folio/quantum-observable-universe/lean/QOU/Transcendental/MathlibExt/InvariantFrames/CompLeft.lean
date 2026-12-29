import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# The composition of a linear map with a family of linear maps

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.comp_left_smooth`
-/

namespace MathlibExt.InvariantFrames

open scoped ContDiff

/-- **The composition of a linear map with a smooth family of linear maps is smooth**, and its
derivative is the composition with the derivative. -/
theorem comp_left_smooth {V W F K : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup K] [NormedSpace ℝ K] (j : F →L[ℝ] K) {ϑ : V → W →L[ℝ] F}
    (h : ContDiff ℝ ∞ ϑ) : ContDiff ℝ ∞ (fun a => j.comp (ϑ a)) ∧
      ∀ a x y, fderiv ℝ (fun a => j.comp (ϑ a)) a x y = j (fderiv ℝ ϑ a x y) := by
  refine ⟨contDiff_const.clm_comp h, fun a x y => ?_⟩
  have h1 := (h.differentiable (by simp) a).hasFDerivAt
  have h2 : HasFDerivAt (fun a => j.comp (ϑ a)) _ a :=
    ((ContinuousLinearMap.compL ℝ W F K) j).hasFDerivAt.comp a h1
  rw [h2.fderiv]
  rfl

end MathlibExt.InvariantFrames
