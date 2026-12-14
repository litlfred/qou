import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LeLogBorTermPeakAdd

/-!
# `BorromeanSharpBand`, step 19 of 26: `le_log_borTerm_peak_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 le_log_borTerm_peak_sub
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Left side, lower.** For `1 ≤ m ≤ W` in range:
`log T_{l₀−m} ≥ log T_{l₀} − 2ηm − 2λh(m² + m)`. -/
theorem le_log_borTerm_peak_sub {N m W : ℕ} (hN : 4 ≤ N) (hm : m ≤ W)
    (hW : N ≤ 2 * (borPeak N - W) + 1) (hWp : W ≤ borPeak N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2) :
    Real.log (borromeanTerm N (borPeak N)) - 2 * borEta N * m
        - 2 * borLam N W * (π / N) * ((m : ℝ) ^ 2 + m)
      ≤ Real.log (borromeanTerm N (borPeak N - m)) := by
  obtain ⟨hh0, hh4', hh1⟩ := borH_bounds_alg (h := π / N) (p := π) (N := N)
    (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) Real.pi_pos Real.pi_lt_four hN
  have hh4 : π / N ≤ π / 4 := by linarith
  have hpi := Real.pi_pos
  have hlam : 0 ≤ borLam N W := by
    unfold borLam; apply div_nonneg (by norm_num); linarith
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega)
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N - (m + 1)) (by omega)
      (by omega) (by have := borPeak_lt hN; omega)
    rw [show borPeak N - (m + 1) + 1 = borPeak N - m by omega] at hstep
    obtain ⟨he0, he1⟩ := borPeak_eps hN
    have hu : borU N (borPeak N - (m + 1)) = π / 2 + ((4 * (borPeak N : ℝ) + 4 - 3 * N) / 2 - 2 * ((m + 1 : ℕ) : ℝ)) * (π / N) :=
      borU_peak_sub_alg (p := π) (h := π / N) (p2 := π / 2) (e := (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2) hN (by omega)
        (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) (by ring) (by ring)
    push_cast at hu
    have hmW : (m : ℝ) + 1 ≤ W := by exact_mod_cast hm
    have hd0 : borU N (borPeak N - (m + 1)) - π / 2 ≤ 0 := by rw [hu]; nlinarith
    have hd1 : π / 2 - borU N (borPeak N - (m + 1)) ≤ (2 * (m : ℝ) + 2) * (π / N) := by
      rw [hu]; nlinarith
    have hwin : |borU N (borPeak N - (m + 1)) - π / 2| ≤ 2 * ((W : ℝ) + 1) * (π / N) := by
      rw [abs_of_nonpos hd0]; nlinarith
    have hφ := abs_borPhi_sub_le hh0 hwin hτ hτπ
    rw [abs_of_nonpos hd0] at hφ
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hφ' := (abs_le.mp hφ).2
    have hprod : borLam N W * (-(borU N (borPeak N - (m + 1)) - π / 2))
        ≤ borLam N W * ((2 * (m : ℝ) + 2) * (π / N)) :=
      mul_le_mul_of_nonneg_left (by linarith) hlam
    unfold borLam at hprod ih' hφ' ⊢
    unfold borEta at ih' ⊢
    rw [show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    nlinarith [hstep, hφ', hη1, hprod, ih']

end QOU.Knot.FigureEightVolume
