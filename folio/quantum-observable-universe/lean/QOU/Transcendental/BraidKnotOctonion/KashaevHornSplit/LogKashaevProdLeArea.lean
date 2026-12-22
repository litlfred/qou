import QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit.SumLogSincNonpos
import QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit.SumLogTwoSinSplit
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero

/-!
# `KashaevHornSplit`, step 3 of 3: `log_kashaevProd_le_area`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevHornSplit.lean`, which holds step 1.

Archimedean step: T2 log_kashaevProd_le_area
-/

namespace QOU.Knot.FigureEightVolume
open Real Finset

/-- **Closed-form area bound.** Every tower term is bounded by its horn-area part. -/
theorem log_kashaevProd_le_area {N k : ℕ} (hkN : k < N) :
    Real.log (kashaevProd N k)
      ≤ 2 * ((k : ℝ) * Real.log (2 * π / N) + Real.log (Nat.factorial k)) := by
  rw [log_kashaevProd_horn hkN]
  linarith [sum_logSinc_nonpos hkN]

end QOU.Knot.FigureEightVolume
