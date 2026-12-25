import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.AbsLogPeakSubVolLe
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LeLogKashaev
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `KashaevSharpBand`, step 4 of 6: `bandLowerIndex_spec`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevSharpBand.lean`, which holds step 1.

Archimedean step: T2 bandLowerIndex_spec
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The lower split point satisfies `le_log_kashaev`'s hypotheses for `N ≥ 6`. -/
theorem bandLowerIndex_spec {N : ℕ} (hN : 6 ≤ N) :
    1 ≤ bandLowerIndex N ∧ bandLowerIndex N ≤ 5 * N / 6
      ∧ Real.sqrt 3 * π * (bandLowerIndex N : ℝ) ^ 2 ≤ N := by
  unfold bandLowerIndex
  refine ⟨Nat.sqrt_pos.mpr (by omega), ?_, ?_⟩
  · have := Nat.sqrt_le_self (N / 6); omega
  · have hsq : Nat.sqrt (N / 6) * Nat.sqrt (N / 6) ≤ N / 6 := Nat.sqrt_le (N / 6)
    have h6 : 6 * (N / 6) ≤ N := Nat.mul_div_le N 6
    have hsqR : ((Nat.sqrt (N / 6) : ℕ) : ℝ) ^ 2 * 6 ≤ N := by
      have : Nat.sqrt (N / 6) * Nat.sqrt (N / 6) * 6 ≤ N := by nlinarith
      have h' : ((Nat.sqrt (N / 6) * Nat.sqrt (N / 6) * 6 : ℕ) : ℝ) ≤ N := by
        exact_mod_cast this
      push_cast at h'
      nlinarith
    have hs3 : Real.sqrt 3 < 1.75 := by
      rw [Real.sqrt_lt' (by norm_num)]; norm_num
    have hpi := Real.pi_lt_d2
    have hc : Real.sqrt 3 * π ≤ 6 := by
      have := Real.sqrt_nonneg 3
      nlinarith [Real.pi_pos]
    have hm : (0 : ℝ) ≤ ((Nat.sqrt (N / 6) : ℕ) : ℝ) ^ 2 := by positivity
    nlinarith

end QOU.Knot.FigureEightVolume
