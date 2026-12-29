import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Exchanging the arguments of a smooth family of bilinear maps

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.contDiffAt_flip`
-/

namespace MathlibExt.InvariantFrames

/-- **Exchanging the arguments of a smooth family of bilinear maps.** -/
theorem contDiffAt_flip {X E F G : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G] {n : WithTop ℕ∞} {f : X → E →L[ℝ] F →L[ℝ] G} {x : X}
    (hf : ContDiffAt ℝ n f x) : ContDiffAt ℝ n (fun y => (f y).flip) x := by
  have h : ContDiff ℝ n (ContinuousLinearMap.flipₗᵢ ℝ E F G) := LinearIsometryEquiv.contDiff _
  exact h.contDiffAt.comp x hf

end MathlibExt.InvariantFrames
