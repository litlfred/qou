import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.LogKashaevConstantCut

/-!
# `vol41_mem_constant_cut`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut`:
The 4₁ constant as an explicit per-level cut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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
