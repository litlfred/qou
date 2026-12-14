import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.AbsLogBorromeanPeakSubLe

/-!
# `BorromeanSharpBand`, step 25 of 26: `borromeanKashaev_band`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 borromeanKashaev_band
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 6 — the sharp band and the `8G` cut -/

/-- **The sharp Borromean band.**  For `N ≥ 48` and a lower window `W` as in
`peak_mul_le_borromeanKashaev` with `L_W > 0`,

    c_N − e_N + log(L_W/(√N/2)) ≤ log⟨B⟩_N − 4NG/π − (3/2) log N + 2 log 2
                                 ≤ c_N + e_N + log(U_N/(√N/2)).

`c_N, e_N → 0` and both Gaussian widths are `(√N/2)(1 + O(N^{−1/2}))`. -/
theorem borromeanKashaev_band {N W : ℕ} (hN : 48 ≤ N) (hWr : borPeak N + W + 1 ≤ N)
    (hWl : N ≤ 2 * (borPeak N - W) + 1) (hWp : W ≤ borPeak N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2)
    (hlow : 0 < borLower N W) :
    borCentre N - borPeakErr N + Real.log (borLower N W / (Real.sqrt N / 2))
      ≤ Real.log (borromeanKashaev N) - 4 * N * Cl_2 (π / 2) / π
          - 3 / 2 * Real.log N + 2 * Real.log 2
    ∧ Real.log (borromeanKashaev N) - 4 * N * Cl_2 (π / 2) / π
          - 3 / 2 * Real.log N + 2 * Real.log 2
      ≤ borCentre N + borPeakErr N + Real.log (borUpper N / (Real.sqrt N / 2)) := by
  have hN4 : 4 ≤ N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  set T0 := borromeanTerm N (borPeak N) with hT0
  have hT0pos : 0 < T0 := borromeanTerm_pos (by omega) (by have := borPeak_lt hN4; omega)
    (by have := borPeak_lt hN4; omega)
  have hpk := abs_le.mp (abs_log_borromeanPeak_sub_le (N := N) (by omega))
  rw [← hT0] at hpk
  have hup := borromeanKashaev_le_peak_mul hN
  have hlo := peak_mul_le_borromeanKashaev hN4 hWr hWl hWp hτ hτπ
  have hU0 : 0 < borUpper N := by unfold borUpper; positivity
  have hB0 : 0 < borromeanKashaev N := borromeanKashaev_pos N (by omega)
  have hsq : Real.log (Real.sqrt N / 2) = Real.log N / 2 - Real.log 2 := by
    rw [Real.log_div (Real.sqrt_pos.mpr hNpos).ne' (by norm_num), Real.log_sqrt hNpos.le]
  have hsqpos : 0 < Real.sqrt N / 2 := by positivity
  have hlogU : Real.log (borromeanKashaev N) ≤ Real.log T0 + Real.log (borUpper N) := by
    rw [← Real.log_mul hT0pos.ne' hU0.ne']; exact Real.log_le_log hB0 hup
  have hlogL : Real.log T0 + Real.log (borLower N W) ≤ Real.log (borromeanKashaev N) := by
    rw [← Real.log_mul hT0pos.ne' hlow.ne']; exact Real.log_le_log (by positivity) hlo
  rw [Real.log_div hU0.ne' hsqpos.ne', Real.log_div hlow.ne' hsqpos.ne', hsq]
  constructor <;> linarith [hpk.1, hpk.2]

end QOU.Knot.FigureEightVolume
