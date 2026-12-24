import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.ContinuousAtRealRoot

/-!
# `FiveTwoRootLabelling`, step 5 of 37: `realRootPath_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 realRootPath_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 4. Along the arc — and `Y₁` is real-valued *as a function*

`c = cos φ ≤ 1 < 3/2` for **every** `φ`, so the arc never leaves the regime of
§3 and there is no side condition to carry here at all. -/

/-- The real root along the transport arc, as a function of `φ`. -/
noncomputable def realRootPath (φ : ℝ) : ℝ := realRoot (Real.cos φ)

theorem realRootPath_pos (φ : ℝ) : 0 < realRootPath φ := realRoot_pos _

end QOU.QBeta.FiveTwoDeformedSaddle
