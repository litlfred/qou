import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.QuarterLeSin

/-!
# `KashaevConstant`, step 22 of 37: `window_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 window_mem
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- The window sits in `[3π/4, 11π/12]` once `12(W+1) ≤ N`. -/
theorem window_mem {N : ℕ} (hN : 12 ≤ N) (hW : 12 * (winW N + 1) ≤ N) {x : ℝ}
    (hx : x ∈ Set.Icc (((5 * N / 6 - winW N : ℕ) : ℝ) * π / N)
        (((5 * N / 6 + winW N : ℕ) : ℝ) * π / N)) :
    3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hWk : winW N ≤ 5 * N / 6 := by omega
  have h1 : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h2 : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have h1R : 6 * ((5 * N / 6 : ℕ) : ℝ) ≤ 5 * N := by exact_mod_cast h1
  have h2R : 5 * (N : ℝ) < 6 * ((5 * N / 6 : ℕ) : ℝ) + 6 := by exact_mod_cast h2
  have hWR : 12 * ((winW N : ℝ) + 1) ≤ N := by exact_mod_cast hW
  obtain ⟨hx1, hx2⟩ := hx
  rw [Nat.cast_sub hWk, Nat.cast_add] at *
  constructor
  · refine le_trans ?_ hx1
    rw [le_div_iff₀ hNR]; nlinarith
  · refine hx2.trans ?_
    rw [div_le_iff₀ hNR]; nlinarith

end QOU.Knot.FigureEightVolume
