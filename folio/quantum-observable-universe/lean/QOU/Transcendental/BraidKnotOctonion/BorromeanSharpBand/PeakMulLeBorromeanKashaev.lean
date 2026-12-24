import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorromeanKashaevLePeakMul

/-!
# `BorromeanSharpBand`, step 22 of 26: `peak_mul_le_borromeanKashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 peak_mul_le_borromeanKashaev
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The lower Gaussian rate `b_W = 2λ_W h`. -/
noncomputable def borLowRate (N W : ℕ) : ℝ := 2 * borLam N W * (π / N)

/-- The lower factor `L_W = e^{−2ηW}(√(π/b_W) − 2T_W − 3)`,
`T_W = e^{−b(W+2)²}/(b(W+2))`. -/
noncomputable def borLower (N W : ℕ) : ℝ :=
  Real.exp (-(2 * borEta N * W))
    * (Real.sqrt (π / borLowRate N W)
       - 2 * (Real.exp (-borLowRate N W * ((W : ℝ) + 2) ^ 2)
              / (borLowRate N W * ((W : ℝ) + 2))) - 3)

set_option maxHeartbeats 1000000 in
/-- **Lower band.**  For a window `W` with `l₀ + W + 1 ≤ N`, `N ≤ 2(l₀ − W) + 1`
and `τ = 2(W+1)h` small: `T_{l₀}·L_W ≤ ⟨B⟩_N`. -/
theorem peak_mul_le_borromeanKashaev {N W : ℕ} (hN : 4 ≤ N) (hWr : borPeak N + W + 1 ≤ N)
    (hWl : N ≤ 2 * (borPeak N - W) + 1) (hWp : W ≤ borPeak N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2) :
    borromeanTerm N (borPeak N) * borLower N W ≤ borromeanKashaev N := by
  obtain ⟨hh0, hh4', hh1⟩ := borH_bounds_alg (h := π / N) (p := π) (N := N)
    (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) Real.pi_pos Real.pi_lt_four hN
  have hh4 : π / N ≤ π / 4 := by linarith
  have hpi := Real.pi_pos
  have hge := borPeak_ge hN
  have hlt := borPeak_lt hN
  set T0 := borromeanTerm N (borPeak N) with hT0
  have hT0 : 0 < T0 := borromeanTerm_pos (by omega) (by omega) (by omega)
  have hlam : 0 < borLam N W := by unfold borLam; apply div_pos (by norm_num); linarith
  set b := borLowRate N W with hb
  have hb0 : 0 < b := by rw [hb]; unfold borLowRate; positivity
  have hη : 0 ≤ borEta N := by
    have := borPhi_pi_div_two_bounds hh0 hh1.le; unfold borEta; linarith [this.1, this.2]
  set D := Real.exp (-(2 * borEta N * W)) with hD
  have hD0 : 0 < D := Real.exp_pos _
  have hD1 : D ≤ 1 := by rw [hD]; apply Real.exp_le_one_iff.mpr; nlinarith [(Nat.cast_nonneg W : (0:ℝ) ≤ W)]
  set S := ∑ k ∈ Finset.range (W + 2), Real.exp (-b * (k : ℝ) ^ 2) with hS
  -- right window
  have hR : T0 * (S - 1) ≤ ∑ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m) := by
    have hsub : ∑ m ∈ Finset.range (W + 1), borromeanTerm N (borPeak N + m)
        ≤ ∑ m ∈ Finset.range (N - borPeak N), borromeanTerm N (borPeak N + m) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
        (fun m hm _ => (borromeanTerm_pos (by omega) (by have := Finset.mem_range.mp hm; omega)
          (by have := Finset.mem_range.mp hm; omega)).le)
    have hterm : ∀ m ∈ Finset.range (W + 1),
        T0 * Real.exp (-b * (((m + 1 : ℕ) : ℝ)) ^ 2) ≤ borromeanTerm N (borPeak N + m) := by
      intro m hm
      have hm' := Finset.mem_range.mp hm
      have hpos : 0 < borromeanTerm N (borPeak N + m) :=
        borromeanTerm_pos (by omega) (by omega) (by omega)
      have hl := le_log_borTerm_peak_add (N := N) (m := m) (W := W) hN (by omega) hWr hτ hτπ
      rw [← Real.exp_log hpos, ← Real.exp_log hT0, ← Real.exp_add]
      apply Real.exp_le_exp.mpr
      have hm0 : (0:ℝ) ≤ m := by positivity
      have : b * (((m + 1 : ℕ) : ℝ)) ^ 2 ≥ 2 * borLam N W * (π / N) * ((m : ℝ) ^ 2 + m) := by
        rw [hb]; unfold borLowRate; push_cast
        have := mul_pos hlam hh0
        nlinarith
      linarith
    have hS' : S - 1 = ∑ m ∈ Finset.range (W + 1), Real.exp (-b * (((m + 1 : ℕ) : ℝ)) ^ 2) := by
      rw [hS, Finset.sum_range_succ']; simp
    calc T0 * (S - 1) = ∑ m ∈ Finset.range (W + 1), T0 * Real.exp (-b * (((m + 1 : ℕ) : ℝ)) ^ 2) := by
          rw [hS', Finset.mul_sum]
      _ ≤ _ := Finset.sum_le_sum hterm
      _ ≤ _ := hsub
  -- left window
  have hL : T0 * D * (S - 2) ≤ ∑ x ∈ Finset.range (borPeak N - N / 2),
      borromeanTerm N (borPeak N - (x + 1)) := by
    have hsub : ∑ x ∈ Finset.range W, borromeanTerm N (borPeak N - (x + 1))
        ≤ ∑ x ∈ Finset.range (borPeak N - N / 2), borromeanTerm N (borPeak N - (x + 1)) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
        (fun x hx _ => (borromeanTerm_pos (by omega) (by have := Finset.mem_range.mp hx; omega)
          (by have := Finset.mem_range.mp hx; omega)).le)
    have hterm : ∀ x ∈ Finset.range W,
        T0 * D * Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) ≤ borromeanTerm N (borPeak N - (x + 1)) := by
      intro x hx
      have hx' := Finset.mem_range.mp hx
      have hpos : 0 < borromeanTerm N (borPeak N - (x + 1)) :=
        borromeanTerm_pos (by omega) (by omega) (by omega)
      have hl := le_log_borTerm_peak_sub (N := N) (m := x + 1) (W := W) hN (by omega) hWl hWp hτ hτπ
      rw [← Real.exp_log hpos, ← Real.exp_log hT0, hD, ← Real.exp_add, ← Real.exp_add]
      apply Real.exp_le_exp.mpr
      have hxW : ((x + 1 : ℕ) : ℝ) ≤ W := by exact_mod_cast hx'
      have hηW : 2 * borEta N * ((x + 1 : ℕ) : ℝ) ≤ 2 * borEta N * W := by nlinarith
      have : b * (((x + 2 : ℕ) : ℝ)) ^ 2
          ≥ 2 * borLam N W * (π / N) * ((((x + 1 : ℕ) : ℝ)) ^ 2 + ((x + 1 : ℕ) : ℝ)) := by
        rw [hb]; unfold borLowRate; push_cast
        have := mul_pos hlam hh0
        have hx0 : (0:ℝ) ≤ x := by positivity
        nlinarith
      linarith
    have hS2 : S - 2 ≤ ∑ x ∈ Finset.range W, Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) := by
      rw [hS, Finset.sum_range_succ', Finset.sum_range_succ']
      have e1 : Real.exp (-b * ((0 : ℕ) : ℝ) ^ 2) = 1 := by norm_num
      have e2 : Real.exp (-b * (((0 + 1 : ℕ) : ℝ)) ^ 2) ≤ 1 := by
        apply Real.exp_le_one_iff.mpr; push_cast; nlinarith
      have e3 : ∑ x ∈ Finset.range W, Real.exp (-b * (((x + 1 + 1 : ℕ) : ℝ)) ^ 2)
          = ∑ x ∈ Finset.range W, Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) :=
        Finset.sum_congr rfl fun x _ => by rw [show x + 1 + 1 = x + 2 by ring]
      linarith
    have hTD : 0 ≤ T0 * D := by positivity
    calc T0 * D * (S - 2)
        ≤ T0 * D * ∑ x ∈ Finset.range W, Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) :=
          mul_le_mul_of_nonneg_left hS2 hTD
      _ = ∑ x ∈ Finset.range W, T0 * D * Real.exp (-b * (((x + 2 : ℕ) : ℝ)) ^ 2) := by
          rw [Finset.mul_sum]
      _ ≤ _ := Finset.sum_le_sum hterm
      _ ≤ _ := hsub
  have hG := MathlibExt.half_sqrt_sub_tail_le_sum_exp_neg_mul_sq hb0 (W + 1)
  push_cast at hG
  rw [show ((W : ℝ) + 1 + 1) = (W : ℝ) + 2 by ring] at hG
  have hS1 : 1 ≤ S := by
    rw [hS, Finset.sum_range_succ']
    have e0 : Real.exp (-b * ((0 : ℕ) : ℝ) ^ 2) = 1 := by norm_num
    have := Finset.sum_nonneg (s := Finset.range (W + 1))
      (f := fun i => Real.exp (-b * (((i + 1 : ℕ) : ℝ)) ^ 2)) fun _ _ => (Real.exp_pos _).le
    linarith
  rw [borromeanKashaev, sum_split_peak (borromeanTerm N) hN]
  unfold borLower
  rw [← hD, ← hb]
  have hR' : T0 * D * (S - 1) ≤ T0 * (S - 1) := by
    have := mul_le_mul_of_nonneg_left hD1 (by nlinarith : (0:ℝ) ≤ T0 * (S - 1)); nlinarith
  have hTD : 0 ≤ T0 * D := by positivity
  have hG2 : T0 * D * (Real.sqrt (π / b) - 2 * (Real.exp (-b * ((W : ℝ) + 2) ^ 2)
      / (b * ((W : ℝ) + 2))) - 3) ≤ T0 * D * (2 * S - 3) :=
    mul_le_mul_of_nonneg_left (by linarith) hTD
  have e : T0 * D * (2 * S - 3) = T0 * D * (S - 1) + T0 * D * (S - 2) := by ring
  have e2 : T0 * (D * (Real.sqrt (π / b) - 2 * (Real.exp (-b * ((W : ℝ) + 2) ^ 2)
      / (b * ((W : ℝ) + 2))) - 3)) = T0 * D * (Real.sqrt (π / b) - 2 * (Real.exp (-b * ((W : ℝ) + 2) ^ 2)
      / (b * ((W : ℝ) + 2))) - 3) := by ring
  rw [e2]
  linarith [hR, hL, hR', hG2, e]

end QOU.Knot.FigureEightVolume
