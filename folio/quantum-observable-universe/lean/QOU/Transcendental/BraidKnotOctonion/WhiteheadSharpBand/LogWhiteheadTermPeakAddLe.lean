import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.LogWhiteheadTermSuccSub

/-!
# `WhiteheadSharpBand`, step 10 of 24: `log_whiteheadTerm_peak_add_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 log_whiteheadTerm_peak_add_le
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Gaussian majorant on the right of the peak** (global, every `m`):
`log S_{k₀+m} ≤ log S_{k₀} − κ_N h·m(m−1)`. -/
theorem log_whiteheadTerm_peak_add_le {M m : ℕ} (hm : whPeak M + m ≤ M) :
    Real.log (whiteheadTerm (2 * M + 1) M (whPeak M + m))
      ≤ Real.log (whiteheadTerm (2 * M + 1) M (whPeak M))
        - whCurv M * (π / ((2 * M + 1 : ℕ) : ℝ)) * ((m : ℝ) * ((m : ℝ) - 1)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hm' : whPeak M + m < M := by omega
    have ih' := ih (by omega)
    have hstep := log_whiteheadTerm_succ_sub (M := M) (k := whPeak M + m) hm'
    obtain ⟨hσ1, hσ2⟩ := whSigma_bounds M
    have hpi := Real.pi_pos
    have hh : 0 < π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
    obtain ⟨hp0, hp1⟩ := peak_parity M
    have ht0 : (m : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)) ≤ whOffset M (whPeak M + m) := by
      unfold whOffset; rw [QOU.Core.WhiteheadBand.offset_peak_add]; nlinarith
    have ht0' : 0 ≤ whOffset M (whPeak M + m) := le_trans (by positivity) ht0
    have htσ : whOffset M (whPeak M + m) < whSigma M := by
      unfold whOffset whSigma
      have : (2 * ((whPeak M + m : ℕ) : ℝ) + 1 - M) < (M : ℝ) + 1 := by
        have : ((whPeak M + m : ℕ) : ℝ) < M := by exact_mod_cast hm'
        linarith
      have := mul_lt_mul_of_pos_right this hh
      linarith
    have hpsi := psi_le_neg_curv_mul (by linarith) hσ2 ht0' htσ
    have hκ : 0 ≤ whCurv M := by
      unfold whCurv
      apply div_nonneg
      · exact Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
      · positivity
    have hmono : whCurv M * ((m : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)))
        ≤ whCurv M * whOffset M (whPeak M + m) := mul_le_mul_of_nonneg_left ht0 hκ
    rw [show whPeak M + (m + 1) = whPeak M + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    unfold whCurv at hmono hpsi ih' ⊢
    nlinarith [hstep, hpsi, hmono, ih']

end QOU.Knot.FigureEightVolume
