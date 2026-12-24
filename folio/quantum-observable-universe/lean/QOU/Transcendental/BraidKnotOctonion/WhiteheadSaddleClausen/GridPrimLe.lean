import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.TendstoDevErr

/-!
# `WhiteheadSaddleClausen`, step 21 of 28: `gridPrim_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 gridPrim_le
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

theorem gridPrim_le {N K : ℕ} (hN : 4 ≤ N) (hK : 1 ≤ K) (hKN : K ≤ N - 1) :
    gridPrim N K ≤ -QOU.Knot.clausen (2 * ((K : ℝ) * (π / N))) / 2 + devErr N := by
  have h := QOU.Knot.abs_deviation_le hN hK hKN
  rw [abs_le] at h
  simp only [gridPrim, devErr]; linarith [h.2]

end QOU.Knot.WhiteheadSaddle
