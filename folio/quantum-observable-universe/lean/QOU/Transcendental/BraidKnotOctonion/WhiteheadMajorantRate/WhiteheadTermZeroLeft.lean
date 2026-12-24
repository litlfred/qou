import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.WhiteheadFunctional2Saddle

/-!
# `WhiteheadMajorantRate`, step 10 of 14: `whiteheadTerm_zero_left`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T1 whiteheadTerm_zero_left
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## W6b — the per-term grid ceiling -/

/-- The empty window: `S_{0,k} = 1`. -/
theorem whiteheadTerm_zero_left (N k : ℕ) : whiteheadTerm N 0 k = 1 := by
  unfold whiteheadTerm whiteheadNum whiteheadDen
  rw [Finset.Icc_eq_empty (by omega : ¬k + 1 ≤ k + 0),
    Finset.Icc_eq_empty (by omega : ¬(1:ℕ) ≤ 0)]
  simp

end QOU.Knot.FigureEightVolume
