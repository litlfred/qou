import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.WhiteheadTermPeakAddLe

/-!
# `WhiteheadSharpBand`, step 13 of 24: `whiteheadKashaev_le_peak_mul`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 whiteheadKashaev_le_peak_mul
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The right half `A = Σ_{m ≤ M−k₀} S_{k₀+m}`. -/
noncomputable def whRight (M : ℕ) : ℝ :=
  ∑ m ∈ Finset.range (M + 1 - whPeak M), whiteheadTerm (2 * M + 1) M (whPeak M + m)

/-- **Upper band.**  `P_M ≤ S_{k₀}·(4 + √(π/(κ_N h)))`. -/
theorem whiteheadKashaev_le_peak_mul {M : ℕ} (hM1 : 1 ≤ M) :
    whiteheadKashaev (2 * M + 1) M
      ≤ whiteheadTerm (2 * M + 1) M (whPeak M)
        * (4 + Real.sqrt (π / (whCurv M * (π / ((2 * M + 1 : ℕ) : ℝ))))) := by
  obtain ⟨E, hE0, hE2raw, hPraw⟩ := QOU.Core.WhiteheadBand.sym_split (whiteheadTerm (2 * M + 1) M) M
    (fun k hk => by
      unfold whiteheadTerm whiteheadNum
      congr 1
      exact QOU.Core.WhiteheadBand.prod_Icc_reflect
        (fun j : ℕ => (2 * Real.sin ((j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)))) ^ 2) hk
        (fun j hj => by (try dsimp only); rw [sin_reflect hj]))
    (fun k hk => whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := k) (by omega))
    (fun m hm => whiteheadTerm_peak_add_le (M := M) (m := m) hm)
  have hE2 : E ≤ 2 * whiteheadTerm (2 * M + 1) M (whPeak M) := hE2raw
  have hP : whiteheadKashaev (2 * M + 1) M = 2 * whRight M - E := by
    unfold whiteheadKashaev whRight whPeak; exact hPraw
  set S0 := whiteheadTerm (2 * M + 1) M (whPeak M) with hS0
  set h := π / ((2 * M + 1 : ℕ) : ℝ) with hh
  have hpi := Real.pi_pos
  have hh0 : 0 < h := by positivity
  obtain ⟨hσ1, hσ2⟩ := whSigma_bounds M
  have hκ : 0 < whCurv M := by
    unfold whCurv
    apply div_pos
    · apply Real.sin_pos_of_pos_of_lt_pi (by linarith)
      have hN3 : (3:ℝ) ≤ ((2 * M + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 3 ≤ 2 * M + 1)
      have : π / ((2 * M + 1 : ℕ) : ℝ) ≤ π / 3 := div_le_div_of_nonneg_left hpi.le (by norm_num) hN3
      have hsum : 2 * whSigma M = π / 2 + π / ((2 * M + 1 : ℕ) : ℝ) / 2 := by
        have h0 := QOU.Core.WhiteheadBand.half_sum_shift M π (π / ((2 * M + 1 : ℕ) : ℝ))
          (by push_cast; exact mul_div_cancel₀ π (by positivity))
        unfold whSigma; linarith
      linarith
    · have : 0 < Real.sin (whSigma M) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
      positivity
  set a := whCurv M * h with ha
  have ha0 : 0 < a := by positivity
  have hS0pos : 0 < S0 := whiteheadTerm_pos (by unfold whPeak; omega)
  -- each term of A under the Gaussian
  have hterm : ∀ m ∈ Finset.range (M + 1 - whPeak M),
      whiteheadTerm (2 * M + 1) M (whPeak M + m)
        ≤ S0 * Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) := by
    intro m hm
    have hm' := Finset.mem_range.mp hm
    have hl := log_whiteheadTerm_peak_add_le (M := M) (m := m) (by omega)
    have hpos := whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := whPeak M + m) (by omega)
    rw [← Real.exp_log hpos, ← Real.exp_log hS0pos, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    rw [ha]; linarith
  -- the Gaussian sum, shifted by two
  have hgauss : ∀ n : ℕ, ∑ m ∈ Finset.range n, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
      ≤ 2 + Real.sqrt (π / a) / 2 := by
    intro n
    have hmono : ∑ m ∈ Finset.range n, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
        ≤ ∑ m ∈ Finset.range (2 + n), Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
        (fun _ _ _ => (Real.exp_pos _).le)
    rw [Finset.sum_range_add] at hmono
    have h2 : ∑ m ∈ Finset.range 2, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) = 2 := by
      simp [Finset.sum_range_succ]; norm_num
    have hshift : ∑ x ∈ Finset.range n, Real.exp (-a * (((2 + x : ℕ) : ℝ) * (((2 + x : ℕ) : ℝ) - 1)))
        ≤ ∑ x ∈ Finset.range n, Real.exp (-a * ((x : ℝ) + 1) ^ 2) := by
      refine Finset.sum_le_sum fun x _ => Real.exp_le_exp.mpr ?_
      push_cast
      have hx : (0:ℝ) ≤ x := by positivity
      nlinarith
    have hG := MathlibExt.sum_exp_neg_mul_succ_sq_le ha0 n
    linarith
  have hA : whRight M ≤ S0 * (2 + Real.sqrt (π / a) / 2) := by
    unfold whRight
    calc ∑ m ∈ Finset.range (M + 1 - whPeak M), whiteheadTerm (2 * M + 1) M (whPeak M + m)
        ≤ ∑ m ∈ Finset.range (M + 1 - whPeak M),
            S0 * Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) := Finset.sum_le_sum hterm
      _ = S0 * ∑ m ∈ Finset.range (M + 1 - whPeak M),
            Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) := by rw [Finset.mul_sum]
      _ ≤ S0 * (2 + Real.sqrt (π / a) / 2) :=
          mul_le_mul_of_nonneg_left (hgauss _) hS0pos.le
  rw [hP]
  nlinarith [hA, hE0]

end QOU.Knot.FigureEightVolume
