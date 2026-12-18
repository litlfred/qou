import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.KashaevMemModelCut
import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut
import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# `KashaevConstantCut`, step 8 of 10: `log_kashaev_constant_cut`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevConstantCut.lean`, which holds step 1.

Archimedean step: T2 log_kashaev_constant_cut
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- **The explicit log-scale cut with the constant.** For `N ≥ 100`, `12(W+1) ≤ N`, `U(N,W) < 1`:
`ζ_N − e_N + log(1−U) ≤ log⟨4₁⟩_N − N·Vol/2π − (3/2)·log N ≤ ζ_N + e_N + log(1+U)`. -/
theorem log_kashaev_constant_cut {N W : ℕ} (hN : 100 ≤ N) (hW : 12 * (W + 1) ≤ N)
    (hU : cutU N W < 1) :
    cutCentre N - bandPeakErr N + Real.log (1 - cutU N W)
        ≤ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π) - 3 / 2 * Real.log N
      ∧ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π) - 3 / 2 * Real.log N
        ≤ cutCentre N + bandPeakErr N + Real.log (1 + cutU N W) := by
  have hpi := Real.pi_pos
  have hN6 : 6 ≤ N := by omega
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have ha := gaussCoeff_pos hN6
  have hU0 : 0 ≤ cutU N W := (abs_nonneg _).trans (abs_kashaev_div_sub_one_le hN hW)
  have hGpos : 0 < winG N := by unfold winG; positivity
  obtain ⟨hlo, hhi⟩ := kashaev_mem_model_cut hN hW
  have hpk := abs_le.mp (abs_log_peak_sub_vol_le hN6)
  have hlogG : Real.log (winG N)
      = kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6)
        + Real.log (π / kashaevGaussCoeff N (5 * N / 6)) / 2 := by
    unfold winG
    rw [Real.log_mul (Real.exp_pos _).ne' (Real.sqrt_pos.mpr (by positivity)).ne', Real.log_exp,
      Real.log_sqrt (by positivity)]
  have hsplit : Real.log (π / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6)))
      = Real.log (π / kashaevGaussCoeff N (5 * N / 6)) - Real.log N := by
    rw [show π / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6))
        = (π / kashaevGaussCoeff N (5 * N / 6)) / N by field_simp,
      Real.log_div (by positivity) hNR.ne']
  have hgG : 0 < kashaevProd N (5 * N / 6) * winG N := mul_pos hg hGpos
  have hlog_gG : Real.log (kashaevProd N (5 * N / 6) * winG N)
      = Real.log (kashaevProd N (5 * N / 6)) + Real.log (winG N) :=
    Real.log_mul hg.ne' hGpos.ne'
  have h1U : 0 < 1 - cutU N W := by linarith
  have hlow : 0 < kashaevProd N (5 * N / 6) * winG N * (1 - cutU N W) := mul_pos hgG h1U
  have hK : 0 < kashaev N := lt_of_lt_of_le hlow hlo
  have l1 : Real.log (kashaevProd N (5 * N / 6) * winG N) + Real.log (1 - cutU N W)
      ≤ Real.log (kashaev N) := by
    rw [← Real.log_mul hgG.ne' (by linarith)]
    exact Real.log_le_log hlow hlo
  have l2 : Real.log (kashaev N)
      ≤ Real.log (kashaevProd N (5 * N / 6) * winG N) + Real.log (1 + cutU N W) := by
    rw [← Real.log_mul hgG.ne' (by linarith)]
    exact Real.log_le_log hK hhi
  unfold cutCentre
  rw [hsplit]
  rw [hlog_gG, hlogG] at l1 l2
  constructor <;> linarith [hpk.1, hpk.2]

end QOU.Knot.FigureEightVolume
