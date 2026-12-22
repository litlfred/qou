import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LogKashaevLe
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic

/-!
# `KashaevLogAsymptotic`, step 8 of 8: `le_log_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 le_log_kashaev
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- **`⟨4₁⟩_N` from below, additively.**  `log(m·e^{−1}) = log m − 1`. -/
theorem le_log_kashaev {N m : ℕ} (hN : 6 ≤ N) (hm1 : 1 ≤ m) (hm : m ≤ 5 * N / 6)
    (hsq : Real.sqrt 3 * π * (m : ℝ) ^ 2 ≤ N) :
    Real.log (kashaevProd N (5 * N / 6)) + Real.log m - 1
      ≤ Real.log (kashaev N) := by
  have hg := kashaevProd_argmax_pos hN
  have hmr : (1 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm1
  have hle := le_kashaev hN hm hsq
  have hpos : (0 : ℝ) < kashaevProd N (5 * N / 6) * ((m : ℝ) * Real.exp (-1)) := by
    have : (0 : ℝ) < (m : ℝ) * Real.exp (-1) := by positivity
    exact mul_pos hg this
  have h := Real.log_le_log hpos hle
  rw [Real.log_mul (ne_of_gt hg) (by positivity),
    Real.log_mul (by positivity) (Real.exp_ne_zero _), Real.log_exp] at h
  linarith

end QOU.Knot.FigureEightVolume
