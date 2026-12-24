import QOU.Transcendental.MathlibExt.FrameIntegral.ExtendSnocOfLt

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 6 of 19: `extend_snoc_self`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.extend_snoc_self`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

theorem extend_snoc_self :
    extend (Fin.snoc w x : Fin (k + 1) → EuclideanSpace 𝕜 (Fin n)) k = WithLp.ofLp x := by
  rw [extend, dif_pos (by omega)]
  exact congrArg WithLp.ofLp (Fin.snoc_last (α := fun _ => EuclideanSpace 𝕜 (Fin n)) x w)

end Snoc

end MathlibExt.FrameIntegral
