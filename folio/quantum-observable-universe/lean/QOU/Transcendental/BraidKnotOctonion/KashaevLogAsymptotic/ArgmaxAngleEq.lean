import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic

/-!
# `KashaevLogAsymptotic`, step 2 of 8: `argmax_angle_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 argmax_angle_eq
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- `θ_{k*} = 5π/6 − rπ/(6N)`: the saddle index undershoots the saddle angle by
exactly the remainder's share of one step. -/
theorem argmax_angle_eq {N : ℕ} (hN : 1 ≤ N) :
    ((5 * N / 6 : ℕ) : ℝ) * π / N
      = 5 * π / 6 - ((5 * N % 6 : ℕ) : ℝ) * π / (6 * N) := by
  have hNpos : (0 : ℝ) < N := by
    have : 0 < N := by omega
    exact_mod_cast this
  have hq : (6 : ℝ) * ((5 * N / 6 : ℕ) : ℝ) + ((5 * N % 6 : ℕ) : ℝ)
      = 5 * (N : ℝ) := by
    have h := Nat.div_add_mod (5 * N) 6
    exact_mod_cast congrArg (fun n : ℕ => (n : ℝ)) h
  have hqval : ((5 * N / 6 : ℕ) : ℝ)
      = (5 * (N : ℝ) - ((5 * N % 6 : ℕ) : ℝ)) / 6 := by linarith
  rw [hqval]
  field_simp

end QOU.Knot.FigureEightVolume
