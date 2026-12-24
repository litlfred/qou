import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.AbsLogWhiteheadPeakSubLe

/-!
# `WhiteheadSharpBand`, step 23 of 24: `whiteheadKashaev_band`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 whiteheadKashaev_band
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 6 — the sharp band -/

/-- **The sharp Whitehead band.**  For `M ≥ 7` and any window `W` with
`k₀ + W ≤ M`, `2(Wh)² < 1` and a positive lower factor,

    c_N − e_N + log((√(π/b_W) − 2T_W − 2)/√(N/2))
        ≤ log P_M − 2NG/π + log 2 ≤
    c_N + e_N + log((4 + √(π/(κ_N h)))/√(N/2)).

Both logarithms tend to `0`: the Gaussian widths `√(π/b_W)`, `√(π/(κ_N h))`
are `√(N/2)·(1 + O(N^{−1/2}))`. -/
theorem whiteheadKashaev_band {M W : ℕ} (hM : 7 ≤ M) (hW : whPeak M + W ≤ M)
    (hτ : 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2 < 1)
    (hlow : 0 < Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2) :
    whCentre M - whPeakErr M
        + Real.log ((Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2)
            / Real.sqrt (((2 * M + 1 : ℕ) : ℝ) / 2))
      ≤ Real.log (whiteheadKashaev (2 * M + 1) M)
          - 2 * ((2 * M + 1 : ℕ) : ℝ) * Cl_2 (π / 2) / π + Real.log 2
    ∧ Real.log (whiteheadKashaev (2 * M + 1) M)
          - 2 * ((2 * M + 1 : ℕ) : ℝ) * Cl_2 (π / 2) / π + Real.log 2
      ≤ whCentre M + whPeakErr M
        + Real.log ((4 + Real.sqrt (π / (whCurv M * (π / ((2 * M + 1 : ℕ) : ℝ)))))
            / Real.sqrt (((2 * M + 1 : ℕ) : ℝ) / 2)) := by
  set N : ℝ := ((2 * M + 1 : ℕ) : ℝ) with hNdef
  have hN : 0 < N := by positivity
  set S0 := whiteheadTerm (2 * M + 1) M (whPeak M) with hS0
  have hS0pos : 0 < S0 := whiteheadTerm_pos (by unfold whPeak; omega)
  have hpk := abs_le.mp (abs_log_whiteheadPeak_sub_le hM)
  rw [← hNdef, ← hS0] at hpk
  have hup := whiteheadKashaev_le_peak_mul (M := M) (by omega)
  have hlo := peak_mul_le_whiteheadKashaev hW hτ
  set U := 4 + Real.sqrt (π / (whCurv M * (π / N))) with hU
  set L := Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2 with hL
  have hU0 : 0 < U := by rw [hU]; positivity
  have hP0 : 0 < whiteheadKashaev (2 * M + 1) M := whiteheadKashaev_pos (by omega)
  -- log √(N/2) = (log N − log 2)/2
  have hsq : Real.log (Real.sqrt (N / 2)) = Real.log N / 2 - Real.log 2 / 2 := by
    rw [Real.log_sqrt (by positivity), Real.log_div hN.ne' (by norm_num)]; ring
  have hsqpos : 0 < Real.sqrt (N / 2) := Real.sqrt_pos.mpr (by positivity)
  have hlogU : Real.log (whiteheadKashaev (2 * M + 1) M) ≤ Real.log S0 + Real.log U := by
    rw [← Real.log_mul hS0pos.ne' hU0.ne']; exact Real.log_le_log hP0 hup
  have hlogL : Real.log S0 + Real.log L ≤ Real.log (whiteheadKashaev (2 * M + 1) M) := by
    rw [← Real.log_mul hS0pos.ne' hlow.ne']; exact Real.log_le_log (by positivity) hlo
  rw [Real.log_div hU0.ne' hsqpos.ne', Real.log_div hlow.ne' hsqpos.ne', hsq]
  constructor <;> linarith [hpk.1, hpk.2]

end QOU.Knot.FigureEightVolume
