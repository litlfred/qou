import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LogBorTermPeakAddLeGlobal

/-!
# `BorromeanSharpBand`, step 16 of 26: `log_borTerm_peak_add_le_window`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 log_borTerm_peak_add_le_window
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Right side, window curvature `2 − 3h`.** For `12m ≤ N`:
`log T_{l₀+m} ≤ log T_{l₀} + 2ηm − 2(2−3h)h·m(m−1)`. -/
theorem log_borTerm_peak_add_le_window {N m : ℕ} (hN : 12 ≤ N) (hm : 12 * m ≤ N) :
    Real.log (borromeanTerm N (borPeak N + m))
      ≤ Real.log (borromeanTerm N (borPeak N)) + 2 * borEta N * m
        - 2 * (2 - 3 * (π / N)) * (π / N) * ((m : ℝ) * ((m : ℝ) - 1)) := by
  obtain ⟨hh0, hh4', hh1⟩ := borH_bounds_alg (h := π / N) (p := π) (N := N)
    (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) Real.pi_pos Real.pi_lt_four (by omega : 4 ≤ N)
  have hh4 : π / N ≤ π / 4 := by linarith
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_lt_four
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hκ : 0 ≤ 2 - 3 * (π / N) := by
    have : π / N ≤ π / 12 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
    linarith
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega)
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N + m) (by omega)
      (by have := borPeak_ge (by omega : 4 ≤ N); omega) (by unfold borPeak; omega)
    obtain ⟨he0, he1⟩ := borPeak_eps (by omega : 4 ≤ N)
    have hu : borU N (borPeak N + m) = π / 2 + (2 * ((m : ℕ) : ℝ) + (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2) * (π / N) :=
      borU_peak_add_alg (p := π) (h := π / N) (p2 := π / 2) (e := (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2) (by omega)
        (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) (by ring) (by ring)
    have hu1 : π / 2 ≤ borU N (borPeak N + m) := by rw [hu]; nlinarith
    have hmN : (12 : ℝ) * ((m : ℝ) + 1) ≤ N := by exact_mod_cast hm
    have hmh : (2 * (m : ℝ) + 3 / 2) * (π / N) ≤ π / 6 := by
      have : (2 * (m : ℝ) + 3 / 2) * (π / N) ≤ ((N : ℝ) / 6) * (π / N) :=
        mul_le_mul_of_nonneg_right (by linarith) hh0.le
      have e : ((N : ℝ) / 6) * (π / N) = π / 6 := by field_simp
      linarith
    have hu2 : borU N (borPeak N + m) ≤ 2 * π / 3 := by rw [hu]; nlinarith
    have hu3 : borU N (borPeak N + m) / 2 + π / N ≤ π / 2 := by
      have : π / N ≤ π / 12 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
      linarith
    have hφ := borPhi_le_window hh0 hh1.le hu1 hu2 hu3
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hlin : borU N (borPeak N + m) - π / 2 ≥ 2 * (m : ℝ) * (π / N) := by
      rw [hu]; nlinarith
    have hlin2 : (2 - 3 * (π / N)) * (borU N (borPeak N + m) - π / 2)
        ≥ (2 - 3 * (π / N)) * (2 * (m : ℝ) * (π / N)) := mul_le_mul_of_nonneg_left hlin hκ
    rw [show borPeak N + (m + 1) = borPeak N + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    unfold borEta at ih' ⊢
    nlinarith [hstep, hφ, hη1, hlin2, ih']

end QOU.Knot.FigureEightVolume
