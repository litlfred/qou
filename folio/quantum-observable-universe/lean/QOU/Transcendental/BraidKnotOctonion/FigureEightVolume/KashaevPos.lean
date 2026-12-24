import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevGeOne

/-!
# `FigureEightVolume`, step 10 of 12: `kashaev_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T3 kashaev_pos
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- In particular the Kashaev sum is positive, so `log ⟨4_1⟩_N` is well-defined
    and non-negative for N ≥ 1. -/
theorem kashaev_pos (N : ℕ) (hN : 1 ≤ N) : 0 < kashaev N :=
  lt_of_lt_of_le one_pos (kashaev_ge_one N hN)

end QOU.Knot.FigureEightVolume
