import QOU.Transcendental.MathlibExt.FrameIntegral.MeasurableSetBoundedFrames

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 5 of 19: `extend_snoc_of_lt`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.extend_snoc_of_lt`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

theorem extend_snoc_of_lt {j : ℕ} (hj : j < k) :
    extend (Fin.snoc w x : Fin (k + 1) → EuclideanSpace 𝕜 (Fin n)) j = extend w j := by
  rw [extend, dif_pos (by omega), extend, dif_pos hj]
  exact congrArg WithLp.ofLp (Fin.snoc_castSucc (α := fun _ => EuclideanSpace 𝕜 (Fin n)) x w
      ⟨j, hj⟩)

end Snoc

end MathlibExt.FrameIntegral
