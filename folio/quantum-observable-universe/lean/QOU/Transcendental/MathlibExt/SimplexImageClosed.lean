import QOU.Transcendental.MathlibExt.SingularAffine
import QOU.Transcendental.MathlibExt.StdSimplexCompact

/-!
# The image of a singular simplex is closed

In a Hausdorff space the image of a singular simplex is compact, hence closed.
-/

set_option autoImplicit false

namespace MathlibExt.SimplexImageClosed

open Set MathlibExt.LinearSimplices

/-- The image of a singular simplex of a Hausdorff space is closed. -/
theorem isClosed_range {X : Type*} [TopologicalSpace X] [T2Space X] {n : ℕ} (σ : C(Δ n, X)) :
    IsClosed (range σ) := by
  rw [← image_univ]
  exact ((isCompact_univ_toTopObj n).image σ.continuous).isClosed

end MathlibExt.SimplexImageClosed
