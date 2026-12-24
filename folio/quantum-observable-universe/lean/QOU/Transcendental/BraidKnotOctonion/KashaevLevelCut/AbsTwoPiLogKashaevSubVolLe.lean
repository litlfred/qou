import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut.Vol41MemLevelCut
import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevLevelCut`, step 6 of 6: `abs_two_pi_log_kashaev_sub_vol_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevLevelCut.lean`, which holds step 1.

Archimedean step: T2 abs_two_pi_log_kashaev_sub_vol_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Per-level error, absolute form.**
    `|(2π/N)·log ⟨4₁⟩_N − Vol(4₁)| ≤ (2π/N)·log N + 4·E(N) + (10π/3N)·log 2`. -/
theorem abs_two_pi_log_kashaev_sub_vol_le {N : ℕ} (hN6 : 6 ≤ N) :
    |(2 * π / (N : ℝ)) * Real.log (kashaev N) - VOL_4_1|
      ≤ (2 * π / N) * Real.log N + 4 * masterErr N
          + 10 * π / (3 * N) * Real.log 2 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hlogN : 0 ≤ Real.log (N : ℝ) := Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ N))
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h1 : 0 ≤ (2 * π / N) * Real.log N := by positivity
  have h2 : 0 ≤ 10 * π / (3 * N) * Real.log 2 := by positivity
  obtain ⟨hl, hu⟩ := vol41_mem_level_cut hN6
  rw [abs_le]
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
