import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.LogKashaevConstantCut
import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut
import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# `KashaevConstantCut`, step 9 of 10: `vol41_mem_constant_cut`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevConstantCut.lean`, which holds step 1.

Archimedean step: T2 vol41_mem_constant_cut
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- **The explicit volume cut with the constant.** Same hypotheses; `Vol(4₁)` lies in
`(2π/N)·[log⟨4₁⟩_N − (3/2)log N − ζ_N − e_N − log(1+U), … + e_N − log(1−U)]`. -/
theorem vol41_mem_constant_cut {N W : ℕ} (hN : 100 ≤ N) (hW : 12 * (W + 1) ≤ N)
    (hU : cutU N W < 1) :
    (2 * π / N) * (Real.log (kashaev N) - 3 / 2 * Real.log N - cutCentre N - bandPeakErr N
        - Real.log (1 + cutU N W)) ≤ VOL_4_1
      ∧ VOL_4_1 ≤ (2 * π / N) * (Real.log (kashaev N) - 3 / 2 * Real.log N - cutCentre N
          + bandPeakErr N - Real.log (1 - cutU N W)) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨h1, h2⟩ := log_kashaev_constant_cut hN hW hU
  have hk : (2 * π / N) * ((N : ℝ) * VOL_4_1 / (2 * π)) = VOL_4_1 := by field_simp
  have h0 : (0 : ℝ) ≤ 2 * π / N := by positivity
  constructor
  · have := mul_le_mul_of_nonneg_left
      (show Real.log (kashaev N) - 3 / 2 * Real.log N - cutCentre N - bandPeakErr N
          - Real.log (1 + cutU N W) ≤ (N : ℝ) * VOL_4_1 / (2 * π) by linarith) h0
    linarith
  · have := mul_le_mul_of_nonneg_left
      (show (N : ℝ) * VOL_4_1 / (2 * π) ≤ Real.log (kashaev N) - 3 / 2 * Real.log N - cutCentre N
          + bandPeakErr N - Real.log (1 - cutU N W) by linarith) h0
    linarith

end QOU.Knot.FigureEightVolume
