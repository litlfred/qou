import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.LogWhiteheadTermPeakAddLe

/-!
# `WhiteheadSharpBand`, step 11 of 24: `le_log_whiteheadTerm_peak_add`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 le_log_whiteheadTerm_peak_add
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Gaussian minorant on the right of the peak**, inside a window `m ≤ W`
with `2(Wh)² < 1`: `log S_{k₀+m} ≥ log S_{k₀} − (2h/(1 − 2(Wh)²))·m²`. -/
theorem le_log_whiteheadTerm_peak_add {M m W : ℕ} (hm : m ≤ W) (hW : whPeak M + W ≤ M)
    (hτ : 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2 < 1) :
    Real.log (whiteheadTerm (2 * M + 1) M (whPeak M))
        - 2 * (π / ((2 * M + 1 : ℕ) : ℝ))
          / (1 - 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2) * (m : ℝ) ^ 2
      ≤ Real.log (whiteheadTerm (2 * M + 1) M (whPeak M + m)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hm' : whPeak M + m < M := by omega
    have ih' := ih (by omega)
    have hstep := log_whiteheadTerm_succ_sub (M := M) (k := whPeak M + m) hm'
    obtain ⟨hσ1, hσ2⟩ := whSigma_bounds M
    have hpi := Real.pi_pos
    set h := π / ((2 * M + 1 : ℕ) : ℝ) with hhdef
    have hh : 0 < h := by positivity
    obtain ⟨hp0, hp1⟩ := peak_parity M
    have ht0 : 0 ≤ whOffset M (whPeak M + m) := by
      unfold whOffset; rw [QOU.Core.WhiteheadBand.offset_peak_add]; positivity
    have ht1 : whOffset M (whPeak M + m) ≤ (2 * (m : ℝ) + 1) * h / 2 := by
      unfold whOffset; rw [QOU.Core.WhiteheadBand.offset_peak_add]; nlinarith
    have hmW : (m : ℝ) + 1 ≤ W := by exact_mod_cast hm
    have htτ : whOffset M (whPeak M + m) ≤ (W : ℝ) * h := by nlinarith
    have htσ : whOffset M (whPeak M + m) < whSigma M := by
      unfold whOffset whSigma
      have : (2 * ((whPeak M + m : ℕ) : ℝ) + 1 - M) < (M : ℝ) + 1 := by
        have : ((whPeak M + m : ℕ) : ℝ) < M := by exact_mod_cast hm'
        linarith
      have := mul_lt_mul_of_pos_right this hh
      linarith
    have hpsi := neg_two_mul_div_le_psi hσ1 hσ2 ht0 htτ htσ hτ
    have hden : 0 < 1 - 2 * ((W : ℝ) * h) ^ 2 := by linarith
    set ρ := 1 / (1 - 2 * ((W : ℝ) * h) ^ 2) with hρ
    have hρ0 : 0 < ρ := by positivity
    have hconv : 2 * whOffset M (whPeak M + m) / (1 - 2 * ((W : ℝ) * h) ^ 2)
        = 2 * ρ * whOffset M (whPeak M + m) := by rw [hρ]; field_simp
    have hconv2 : 2 * h / (1 - 2 * ((W : ℝ) * h) ^ 2) = 2 * ρ * h := by rw [hρ]; field_simp
    rw [hconv] at hpsi
    rw [hconv2] at ih' ⊢
    have hb : 2 * ρ * whOffset M (whPeak M + m) ≤ ρ * ((2 * (m : ℝ) + 1) * h) := by
      nlinarith
    rw [show whPeak M + (m + 1) = whPeak M + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    nlinarith [hstep, hpsi, hb, ih']

end QOU.Knot.FigureEightVolume
