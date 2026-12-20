import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.ArgmaxOffsetLe
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic

/-!
# `KashaevLogAsymptotic`, step 4 of 8: `argmax_angle_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 argmax_angle_mem
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- `θ_{k*} ∈ [π/6, 5π/6]`, so `half_le_sin` applies to the whole interval
between it and the saddle — and hence `M = 4` works. -/
theorem argmax_angle_mem {N : ℕ} (hN : 6 ≤ N) :
    π / 6 ≤ ((5 * N / 6 : ℕ) : ℝ) * π / N
      ∧ ((5 * N / 6 : ℕ) : ℝ) * π / N ≤ 5 * π / 6 := by
  have hpi := Real.pi_pos
  have hN6 : (6 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  have hr : ((5 * N % 6 : ℕ) : ℝ) ≤ 5 := by
    have h : 5 * N % 6 ≤ 5 := by omega
    exact_mod_cast h
  have hr0 : (0 : ℝ) ≤ ((5 * N % 6 : ℕ) : ℝ) := Nat.cast_nonneg _
  rw [argmax_angle_eq (by omega : 1 ≤ N)]
  constructor
  · -- `rπ/(6N) ≤ 5π/36 ≤ 5π/6 − π/6`
    have hstep : ((5 * N % 6 : ℕ) : ℝ) * π / (6 * N) ≤ 5 * π / 36 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith
    linarith
  · have : (0 : ℝ) ≤ ((5 * N % 6 : ℕ) : ℝ) * π / (6 * N) := by positivity
    linarith

end QOU.Knot.FigureEightVolume
