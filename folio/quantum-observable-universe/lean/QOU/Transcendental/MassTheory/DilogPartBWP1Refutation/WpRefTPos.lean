import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.WpRefDenomPos

/-!
# `DilogPartBWP1Refutation`, step 4 of 24: `wpRefT_pos`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 wpRefT_pos
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
theorem wpRefT_pos (hx0 : 0 < x) (hx1 : x < 1) (m : ℕ) : 0 < wpRefT x m :=
  div_pos (wpRefL_pos hx0 hx1) (wpRef_denom_pos m)

end QOU.Archimedean
