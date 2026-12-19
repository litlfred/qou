import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut
import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# `KashaevConstantCut`, step 2 of 10: `logKashaevErr_le_window'`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevConstantCut.lean`, which holds step 1.

Archimedean step: T2 logKashaevErr_le_window'
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `logKashaevErr` is `≤ 42/N²` on the window. -/
theorem logKashaevErr_le_window' {N W k' : ℕ} (hN : 12 ≤ N) (hW : 12 * (W + 1) ≤ N)
    (hk' : k' ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W)) :
    logKashaevErr N k' ≤ 42 / (N : ℝ) ^ 2 := by
  have hpi := Real.pi_pos
  have hpi' := Real.pi_lt_d2
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨hk1, hk2⟩ := Finset.mem_Icc.mp hk'
  have hmem : ((k' : ℕ) : ℝ) * π / N ∈ Set.Icc (((5 * N / 6 - W : ℕ) : ℝ) * π / N)
      (((5 * N / 6 + W : ℕ) : ℝ) * π / N) := by
    constructor
    · apply div_le_div_of_nonneg_right _ hNR.le
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast hk1) hpi.le
    · apply div_le_div_of_nonneg_right _ hNR.le
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast hk2) hpi.le
  obtain ⟨hx1, hx2⟩ := window_mem' hN hW hmem
  have hs := quarter_le_sin hx1 hx2
  have hk'N : N ≤ 2 * k' := by omega
  have hk'R : (N : ℝ) ≤ 2 * k' := by exact_mod_cast hk'N
  have hk'pos : (0 : ℝ) < k' := by linarith
  unfold logKashaevErr
  have t1 : 1 / (144 * (k' : ℝ) ^ 2) ≤ 1 / (N : ℝ) ^ 2 := by
    apply one_div_le_one_div_of_le (by positivity); nlinarith
  have hs2 : 1 / 16 ≤ Real.sin ((k' : ℝ) * π / N) ^ 2 := by nlinarith
  have t3 : (π / N) ^ 2 / (12 * Real.sin ((k' : ℝ) * π / N) ^ 2) ≤ 16 * (π / N) ^ 2 / 12 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have : 0 ≤ (π / N) ^ 2 := sq_nonneg _
    nlinarith
  have e : (π / (N : ℝ)) ^ 2 = π ^ 2 / (N : ℝ) ^ 2 := by rw [div_pow]
  rw [e] at t3 ⊢
  have hpisq : π ^ 2 < 10 := by nlinarith
  have key : 2 * (1 / (N : ℝ) ^ 2 + 7 / 12 * (π ^ 2 / N ^ 2) + 16 * (π ^ 2 / N ^ 2) / 12)
      ≤ 42 / (N : ℝ) ^ 2 := by
    rw [show 2 * (1 / (N : ℝ) ^ 2 + 7 / 12 * (π ^ 2 / N ^ 2) + 16 * (π ^ 2 / N ^ 2) / 12)
        = (2 + 23 / 6 * π ^ 2) / (N : ℝ) ^ 2 by field_simp; ring]
    apply div_le_div_of_nonneg_right _ (by positivity); nlinarith
  linarith

end QOU.Knot.FigureEightVolume
