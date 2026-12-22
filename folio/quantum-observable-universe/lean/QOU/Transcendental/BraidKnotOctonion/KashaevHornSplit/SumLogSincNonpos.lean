import QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit.SumLogTwoSinSplit
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero

/-!
# `KashaevHornSplit`, step 2 of 3: `sum_logSinc_nonpos`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevHornSplit.lean`, which holds step 1.

Archimedean step: T2 sum_logSinc_nonpos
-/

namespace QOU.Knot.FigureEightVolume
open Real Finset

/-- The bulk (horn volume) part is nonpositive. -/
theorem sum_logSinc_nonpos {N k : ℕ} (hkN : k < N) :
    ∑ j ∈ Finset.Ico 1 (k + 1), logSinc ((j : ℝ) * π / N) ≤ 0 := by
  apply Finset.sum_nonpos
  intro j hj
  obtain ⟨hj1, hjk⟩ := Finset.mem_Ico.mp hj
  have hN : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hjpos : (0 : ℝ) < j := by exact_mod_cast hj1
  have hjN : (j : ℝ) < N := by exact_mod_cast (by omega : j < N)
  apply logSinc_nonpos (by positivity)
  rw [div_lt_iff₀ hN]; nlinarith [Real.pi_pos]

end QOU.Knot.FigureEightVolume
