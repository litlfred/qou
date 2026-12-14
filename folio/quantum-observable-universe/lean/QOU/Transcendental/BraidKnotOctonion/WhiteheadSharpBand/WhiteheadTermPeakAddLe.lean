import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.LeLogWhiteheadTermPeakAdd

/-!
# `WhiteheadSharpBand`, step 12 of 24: `whiteheadTerm_peak_add_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 whiteheadTerm_peak_add_le
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 4 — the band for `P_M` -/

/-- Each term past the peak is at most the peak term. -/
theorem whiteheadTerm_peak_add_le {M m : ℕ} (hm : whPeak M + m ≤ M) :
    whiteheadTerm (2 * M + 1) M (whPeak M + m) ≤ whiteheadTerm (2 * M + 1) M (whPeak M) := by
  have h := log_whiteheadTerm_peak_add_le hm
  have hκ : 0 ≤ whCurv M := by
    obtain ⟨hσ1, hσ2⟩ := whSigma_bounds M
    have hpi := Real.pi_pos
    unfold whCurv
    apply div_nonneg
    · exact Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
    · positivity
  have hmm : 0 ≤ (m : ℝ) * ((m : ℝ) - 1) := by
    rcases Nat.eq_zero_or_pos m with h0 | h0
    · subst h0; simp
    · have : (1:ℝ) ≤ m := by exact_mod_cast h0
      nlinarith
  have hh : 0 ≤ π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
  have hpos1 := whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := whPeak M + m) (by omega)
  have hpos0 := whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := whPeak M)
    (by unfold whPeak; omega)
  have : Real.log (whiteheadTerm (2 * M + 1) M (whPeak M + m))
      ≤ Real.log (whiteheadTerm (2 * M + 1) M (whPeak M)) := by
    have := mul_nonneg (mul_nonneg hκ hh) hmm
    linarith
  exact (Real.log_le_log_iff hpos1 hpos0).mp this

end QOU.Knot.FigureEightVolume
