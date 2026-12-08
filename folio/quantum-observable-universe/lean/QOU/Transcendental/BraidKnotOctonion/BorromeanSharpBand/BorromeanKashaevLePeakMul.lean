import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.SumExpNegMulMulPredLe

/-!
# `BorromeanSharpBand`, step 21 of 26: `borromeanKashaev_le_peak_mul`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 borromeanKashaev_le_peak_mul
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The window width `W′ = ⌊N/12⌋` where the curvature is at least `2 − 3h`. -/
def borWin (N : ℕ) : ℕ := N / 12

/-- The upper Gaussian rate `a_N = 2(2 − 3h)h`. -/
noncomputable def borUpRate (N : ℕ) : ℝ := 2 * (2 - 3 * (π / N)) * (π / N)

/-- The upper factor `U_N = e^{2ηN}·(4 + √(π/a_N) + N e^{−2hW′(W′+1)})`. -/
noncomputable def borUpper (N : ℕ) : ℝ :=
  Real.exp (2 * borEta N * N)
    * (4 + Real.sqrt (π / borUpRate N)
       + N * Real.exp (-(2 * (π / N)) * ((borWin N : ℝ) * ((borWin N : ℝ) + 1))))

set_option maxHeartbeats 1000000 in
/-- **Upper band.**  For `N ≥ 48`: `⟨B⟩_N ≤ T_{l₀}·U_N`. -/
theorem borromeanKashaev_le_peak_mul {N : ℕ} (hN : 48 ≤ N) :
    borromeanKashaev N ≤ borromeanTerm N (borPeak N) * borUpper N := by
  have hN4 : 4 ≤ N := by omega
  obtain ⟨hh0, hh4', hh1⟩ := borH_bounds_alg (h := π / N) (p := π) (N := N)
    (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) Real.pi_pos Real.pi_lt_four hN4
  have hh4 : π / N ≤ π / 4 := by linarith
  have hpi := Real.pi_pos
  have hge := borPeak_ge hN4
  have hlt := borPeak_lt hN4
  set T0 := borromeanTerm N (borPeak N) with hT0
  have hT0 : 0 < T0 := borromeanTerm_pos (by omega) (by omega) (by omega)
  have hh12 : π / N ≤ π / 48 := div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
  set a := borUpRate N with ha
  have hpi4 := Real.pi_lt_four
  have ha0 : 0 < a := by rw [ha]; unfold borUpRate; apply mul_pos _ hh0; nlinarith
  obtain ⟨hη0, _⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
  have hη : 0 ≤ borEta N := by
    have := borPhi_pi_div_two_bounds hh0 hh1.le; unfold borEta; linarith [this.1, this.2]
  set E := Real.exp (2 * borEta N * N) with hE
  have hE1 : 1 ≤ E := by rw [hE]; apply Real.one_le_exp; positivity
  set c := Real.exp (-(2 * (π / N)) * ((borWin N : ℝ) * ((borWin N : ℝ) + 1))) with hc
  have hc0 : 0 ≤ c := (Real.exp_pos _).le
  -- right terms
  have hright : ∀ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m)
      ≤ T0 * E * (Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) + c) := by
    intro m hm
    have hm' := Finset.mem_range.mp hm
    have hpos : 0 < borromeanTerm N (borPeak N + m) :=
      borromeanTerm_pos (by omega) (by omega) (by omega)
    have hmN : (m : ℝ) ≤ N := by exact_mod_cast (by omega : m ≤ N)
    have hηm : 2 * borEta N * m ≤ 2 * borEta N * N := by nlinarith
    rcases le_or_gt (12 * m) N with hw | hw
    · have hl := log_borTerm_peak_add_le_window (by omega : 12 ≤ N) hw
      have : borromeanTerm N (borPeak N + m) ≤ T0 * E * Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) := by
        rw [← Real.exp_log hpos, ← Real.exp_log hT0, hE, ← Real.exp_add, ← Real.exp_add]
        apply Real.exp_le_exp.mpr
        rw [ha]; unfold borUpRate; linarith
      nlinarith [mul_nonneg (mul_nonneg hT0.le (by linarith : (0:ℝ) ≤ E)) hc0]
    · have hl := log_borTerm_peak_add_le_global hN4 (m := m) (by omega)
      have hW1 : (borWin N : ℝ) + 1 ≤ m := by
        have : borWin N + 1 ≤ m := by unfold borWin; omega
        exact_mod_cast this
      have hW0 : (0:ℝ) ≤ borWin N := by positivity
      have hmm : (borWin N : ℝ) * ((borWin N : ℝ) + 1) ≤ (m : ℝ) * ((m : ℝ) - 1) := by nlinarith
      have : borromeanTerm N (borPeak N + m) ≤ T0 * E * c := by
        rw [← Real.exp_log hpos, ← Real.exp_log hT0, hE, hc, ← Real.exp_add, ← Real.exp_add]
        apply Real.exp_le_exp.mpr
        nlinarith
      nlinarith [mul_nonneg (mul_nonneg hT0.le (by linarith : (0:ℝ) ≤ E)) (Real.exp_pos (-a * ((m : ℝ) * ((m : ℝ) - 1)))).le]
  -- left terms
  have hleft : ∀ x ∈ Finset.range (borPeak N - N / 2), borromeanTerm N (borPeak N - (x + 1))
      ≤ T0 * Real.exp (-a * ((((x + 1 : ℕ) : ℝ)) * (((x + 1 : ℕ) : ℝ) - 1))) := by
    intro x hx
    have hx' := Finset.mem_range.mp hx
    have hpos : 0 < borromeanTerm N (borPeak N - (x + 1)) :=
      borromeanTerm_pos (by omega) (by omega) (by omega)
    have hl := log_borTerm_peak_sub_le (N := N) (m := x + 1) (by omega) (by omega) (by omega)
    rw [← Real.exp_log hpos, ← Real.exp_log hT0, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    rw [ha]; unfold borUpRate; linarith
  have hsumR : ∑ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m)
      ≤ T0 * E * (2 + Real.sqrt (π / a) / 2 + N * c) := by
    calc _ ≤ ∑ m ∈ Finset.range (N - borPeak N),
            T0 * E * (Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) + c) := Finset.sum_le_sum hright
      _ = T0 * E * (∑ m ∈ Finset.range (N - borPeak N), Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
            + ((N - borPeak N : ℕ) : ℝ) * c) := by
          rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range,
            nsmul_eq_mul]
      _ ≤ T0 * E * (2 + Real.sqrt (π / a) / 2 + N * c) := by
          apply mul_le_mul_of_nonneg_left _ (mul_nonneg hT0.le (by linarith))
          have h1 := sum_exp_neg_mul_mul_pred_le ha0 (N - borPeak N)
          have h2 : ((N - borPeak N : ℕ) : ℝ) ≤ N := by exact_mod_cast (by omega : N - borPeak N ≤ N)
          nlinarith
  have hsumL : ∑ x ∈ Finset.range (borPeak N - N / 2), borromeanTerm N (borPeak N - (x + 1))
      ≤ T0 * (2 + Real.sqrt (π / a) / 2) := by
    calc _ ≤ ∑ x ∈ Finset.range (borPeak N - N / 2),
            T0 * Real.exp (-a * ((((x + 1 : ℕ) : ℝ)) * (((x + 1 : ℕ) : ℝ) - 1))) :=
          Finset.sum_le_sum hleft
      _ = T0 * ∑ x ∈ Finset.range (borPeak N - N / 2),
            Real.exp (-a * ((((x + 1 : ℕ) : ℝ)) * (((x + 1 : ℕ) : ℝ) - 1))) := by
          rw [Finset.mul_sum]
      _ ≤ T0 * (2 + Real.sqrt (π / a) / 2) := by
          apply mul_le_mul_of_nonneg_left _ hT0.le
          have h1 := sum_exp_neg_mul_mul_pred_le ha0 (borPeak N - N / 2 + 1)
          rw [Finset.sum_range_succ'] at h1
          have h0 : (0:ℝ) ≤ Real.exp (-a * (((0 : ℕ) : ℝ) * (((0 : ℕ) : ℝ) - 1))) :=
            (Real.exp_pos _).le
          exact le_trans (le_add_of_nonneg_right h0) h1
  rw [borromeanKashaev, sum_split_peak (borromeanTerm N) hN4]
  unfold borUpper
  rw [← hE, ← hc, ← ha]
  have hs0 : 0 ≤ Real.sqrt (π / a) := Real.sqrt_nonneg _
  have hNc : 0 ≤ (N : ℝ) * c := by positivity
  have key : T0 * (2 + Real.sqrt (π / a) / 2) ≤ T0 * E * (2 + Real.sqrt (π / a) / 2) := by
    have := mul_le_mul_of_nonneg_left hE1 (by positivity : (0:ℝ) ≤ T0 * (2 + Real.sqrt (π / a) / 2))
    nlinarith
  linarith [hsumR, hsumL, key]

end QOU.Knot.FigureEightVolume
