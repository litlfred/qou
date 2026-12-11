import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.LeKashaev

/-!
# `KashaevTailBound`, step 18 of 22: `kashaev_le_split`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 kashaev_le_split
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- `⟨4₁⟩_N` bounded above by the three regions. -/
theorem kashaev_le_split {N w : ℕ} (hN : 6 ≤ N) (hw1 : 6 * w ≤ 5 * N)
    (hw2 : 2 * N + 3 ≤ 3 * w) (hwk : w ≤ 5 * N / 6) :
    kashaev N
      ≤ (w : ℝ) * max 1 (kashaevProd N w)
        + kashaevProd N (5 * N / 6) * (2 + Real.sqrt (Real.sqrt 3 * (N : ℝ)) / 2)
        + kashaevProd N (5 * N / 6) * (2 + Real.sqrt ((N : ℝ) / Real.sqrt 3) / 2) := by
  rw [kashaev_eq_sum]; exact sum_kashaevProd_le_split hN hw1 hw2 hwk

end QOU.Knot.FigureEightVolume
