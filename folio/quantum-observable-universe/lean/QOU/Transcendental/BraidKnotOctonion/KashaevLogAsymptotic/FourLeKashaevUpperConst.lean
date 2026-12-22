import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LogKashaevProdArgmax
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic

/-!
# `KashaevLogAsymptotic`, step 6 of 8: `four_le_kashaevUpperConst`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 four_le_kashaevUpperConst
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- It is at least `4` — the two window terms alone contribute that much. -/
theorem four_le_kashaevUpperConst {N w : ℕ} (hN : 6 ≤ N) (hD : 2 ≤ 5 * N / 6 - w) :
    4 ≤ kashaevUpperConst N w := by
  have hpi := Real.pi_pos
  have hD2 : (2 : ℝ) ≤ ((5 * N / 6 - w : ℕ) : ℝ) := by exact_mod_cast hD
  have hNpos : (0 : ℝ) < N := by
    have : 0 < N := by omega
    exact_mod_cast this
  have h1 : (0 : ℝ) ≤ (w : ℝ) / (N : ℝ) ^ 2 := by positivity
  have h2 : (0 : ℝ) ≤ (w : ℝ) * (Real.sqrt 3 * (N : ℝ))
      / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)) := by
    apply div_nonneg (by positivity)
    have : (0 : ℝ) ≤ ((5 * N / 6 - w : ℕ) : ℝ) - 1 := by linarith
    positivity
  have h3 : (0 : ℝ) ≤ Real.sqrt (Real.sqrt 3 * (N : ℝ)) / 2 := by positivity
  have h4 : (0 : ℝ) ≤ Real.sqrt ((N : ℝ) / Real.sqrt 3) / 2 := by positivity
  unfold kashaevUpperConst
  linarith

end QOU.Knot.FigureEightVolume
