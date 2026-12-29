import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.WhiteheadKashaevLePeakMul

/-!
# `WhiteheadSharpBand`, step 14 of 24: `peak_mul_le_whiteheadKashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 peak_mul_le_whiteheadKashaev
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The lower-band Gaussian rate `b_W = 2h/(1 − 2(Wh)²)`. -/
noncomputable def whLowRate (M W : ℕ) : ℝ :=
  2 * (π / ((2 * M + 1 : ℕ) : ℝ)) / (1 - 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2)

/-- The Gaussian tail `T_W = e^{−b(W+1)²}/(b(W+1))`. -/
noncomputable def whTail (M W : ℕ) : ℝ :=
  Real.exp (-whLowRate M W * ((W : ℝ) + 1) ^ 2) / (whLowRate M W * ((W : ℝ) + 1))

/-- **Lower band.**  For a window `W` with `k₀ + W ≤ M` and `2(Wh)² < 1`,
`S_{k₀}·(√(π/b_W) − 2T_W − 2) ≤ P_M`. -/
theorem peak_mul_le_whiteheadKashaev {M W : ℕ} (hW : whPeak M + W ≤ M)
    (hτ : 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2 < 1) :
    whiteheadTerm (2 * M + 1) M (whPeak M)
        * (Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2)
      ≤ whiteheadKashaev (2 * M + 1) M := by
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
  have hpi := Real.pi_pos
  have hh0 : 0 < π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
  have hb : 0 < whLowRate M W := by unfold whLowRate; apply div_pos (by positivity); linarith
  set b := whLowRate M W with hbdef
  have hS0pos : 0 < S0 := whiteheadTerm_pos (by unfold whPeak; omega)
  have hterm : ∀ m ∈ Finset.range (W + 1),
      S0 * Real.exp (-b * (m : ℝ) ^ 2) ≤ whiteheadTerm (2 * M + 1) M (whPeak M + m) := by
    intro m hm
    have hm' := Finset.mem_range.mp hm
    have hl := le_log_whiteheadTerm_peak_add (M := M) (m := m) (W := W) (by omega) hW hτ
    have hpos := whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := whPeak M + m) (by omega)
    rw [← Real.exp_log hpos, ← Real.exp_log hS0pos, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    rw [hbdef]; unfold whLowRate; linarith
  have hsub : ∑ m ∈ Finset.range (W + 1), whiteheadTerm (2 * M + 1) M (whPeak M + m)
      ≤ whRight M := by
    unfold whRight
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
      (fun m hm _ => (whiteheadTerm_pos (by have := Finset.mem_range.mp hm; omega)).le)
  have hG := MathlibExt.half_sqrt_sub_tail_le_sum_exp_neg_mul_sq hb W
  have hA : S0 * (Real.sqrt (π / b) / 2 - whTail M W) ≤ whRight M := by
    calc S0 * (Real.sqrt (π / b) / 2 - whTail M W)
        ≤ S0 * ∑ m ∈ Finset.range (W + 1), Real.exp (-b * (m : ℝ) ^ 2) :=
          mul_le_mul_of_nonneg_left (by unfold whTail; rw [← hbdef]; exact hG) hS0pos.le
      _ = ∑ m ∈ Finset.range (W + 1), S0 * Real.exp (-b * (m : ℝ) ^ 2) := by
          rw [Finset.mul_sum]
      _ ≤ ∑ m ∈ Finset.range (W + 1), whiteheadTerm (2 * M + 1) M (whPeak M + m) :=
          Finset.sum_le_sum hterm
      _ ≤ whRight M := hsub
  rw [hP]
  nlinarith [hA, hE2]

end QOU.Knot.FigureEightVolume
