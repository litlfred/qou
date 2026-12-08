import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.GridPrimLe

/-!
# `WhiteheadSaddleClausen`, step 22 of 28: `gridPrim_ge`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 gridPrim_ge
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

theorem gridPrim_ge {N K : ℕ} (hN : 4 ≤ N) (hK : 1 ≤ K) (hKN : K ≤ N - 1) :
    -QOU.Knot.clausen (2 * ((K : ℝ) * (π / N))) / 2 - devErr N ≤ gridPrim N K := by
  have h := QOU.Knot.abs_deviation_le hN hK hKN
  rw [abs_le] at h
  simp only [gridPrim, devErr]; linarith [h.1]

end QOU.Knot.WhiteheadSaddle
