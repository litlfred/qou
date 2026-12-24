import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LogBorTermPeakAddLeWindow

/-!
# `BorromeanSharpBand`, step 17 of 26: `log_borTerm_peak_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 log_borTerm_peak_sub_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Left side.** For `l₀ − m ≥ ⌈N/2⌉` (i.e. `N ≤ 2(l₀−m)`... in range):
`log T_{l₀−m} ≤ log T_{l₀} − 2(2−3h)h·m(m−1)`. -/
theorem log_borTerm_peak_sub_le {N m : ℕ} (hN12 : 12 ≤ N) (hm : N ≤ 2 * (borPeak N - m) + 1)
    (hmp : m ≤ borPeak N) :
    Real.log (borromeanTerm N (borPeak N - m))
      ≤ Real.log (borromeanTerm N (borPeak N))
        - 2 * (2 - 3 * (π / N)) * (π / N) * ((m : ℝ) * ((m : ℝ) - 1)) := by
  have hN : 4 ≤ N := by omega
  obtain ⟨hh0, hh4', hh1⟩ := borH_bounds_alg (h := π / N) (p := π) (N := N)
    (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) Real.pi_pos Real.pi_lt_four hN
  have hh4 : π / N ≤ π / 4 := by linarith
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_lt_four
  have hκ : 0 ≤ 2 - 3 * (π / N) := by
    have : π / N ≤ π / 12 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN12)
    linarith
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega) (by omega)
    -- step from l = l₀ − (m+1) to l + 1 = l₀ − m
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N - (m + 1)) (by omega)
      (by omega) (by have := borPeak_lt hN; omega)
    rw [show borPeak N - (m + 1) + 1 = borPeak N - m by omega] at hstep
    obtain ⟨he0, he1⟩ := borPeak_eps hN
    have hu : borU N (borPeak N - (m + 1)) = π / 2 + ((4 * (borPeak N : ℝ) + 4 - 3 * N) / 2 - 2 * ((m + 1 : ℕ) : ℝ)) * (π / N) :=
      borU_peak_sub_alg (p := π) (h := π / N) (p2 := π / 2) (e := (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2) hN (by omega)
        (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) (by ring) (by ring)
    push_cast at hu
    have hu0 : 0 < borU N (borPeak N - (m + 1)) := by
      unfold borU
      have : 1 ≤ 2 * (borPeak N - (m + 1)) + 2 - N := by omega
      have h' : (1:ℝ) ≤ ((2 * (borPeak N - (m + 1)) + 2 - N : ℕ) : ℝ) := by exact_mod_cast this
      have := mul_le_mul_of_nonneg_right h' hh0.le
      linarith
    have hu1 : borU N (borPeak N - (m + 1)) ≤ π / 2 := by rw [hu]; nlinarith
    have hφ := borPhi_ge_left hh0 hh1.le hu0 hu1 (by linarith)
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hlin : π / 2 - borU N (borPeak N - (m + 1)) ≥ 2 * (m : ℝ) * (π / N) := by
      rw [hu]; nlinarith
    have hlin2 : (2 - 3 * (π / N)) * (π / 2 - borU N (borPeak N - (m + 1)))
        ≥ (2 - 3 * (π / N)) * (2 * (m : ℝ) * (π / N)) := mul_le_mul_of_nonneg_left hlin hκ
    rw [show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    nlinarith [hstep, hφ, hη0, hlin2, ih']

end QOU.Knot.FigureEightVolume
