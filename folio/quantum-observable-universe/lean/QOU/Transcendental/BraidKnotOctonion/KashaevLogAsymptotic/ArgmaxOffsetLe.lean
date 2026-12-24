import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.ArgmaxAngleEq
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic

/-!
# `KashaevLogAsymptotic`, step 3 of 8: `argmax_offset_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 argmax_offset_le
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- The offset is at most one step, as `log_kashaevProd_saddle` requires. -/
theorem argmax_offset_le {N : ℕ} (hN : 1 ≤ N) :
    |((5 * N / 6 : ℕ) : ℝ) * π / N - 5 * π / 6| ≤ π / N := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by
    have : 0 < N := by omega
    exact_mod_cast this
  have hr : ((5 * N % 6 : ℕ) : ℝ) ≤ 5 := by
    have h : 5 * N % 6 ≤ 5 := by omega
    exact_mod_cast h
  have hr0 : (0 : ℝ) ≤ ((5 * N % 6 : ℕ) : ℝ) := Nat.cast_nonneg _
  rw [argmax_angle_eq hN, show 5 * π / 6 - ((5 * N % 6 : ℕ) : ℝ) * π / (6 * N)
      - 5 * π / 6 = -(((5 * N % 6 : ℕ) : ℝ) * π / (6 * N)) by ring,
    abs_neg, abs_of_nonneg (by positivity)]
  rw [div_le_div_iff₀ (by positivity) hNpos]
  nlinarith [mul_nonneg (mul_nonneg hpi.le hNpos.le)
    (by linarith : (0 : ℝ) ≤ 6 - ((5 * N % 6 : ℕ) : ℝ))]

end QOU.Knot.FigureEightVolume
