import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# `window_mem'`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut`:
The 4₁ constant as an explicit per-level cut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 window_mem'
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology

/-- The window constant `B(N, W)`. -/
noncomputable def cutB (N W : ℕ) : ℝ :=
  84 / (N : ℝ) ^ 2 + 16 * π ^ 2 * (W : ℝ) ^ 3 / (3 * (N : ℝ) ^ 2)
    + 4 * π * (W : ℝ) / N + 16 * π ^ 2 * (W : ℝ) / (6 * (N : ℝ) ^ 2)

/-- The window sits in `[3π/4, 11π/12]` once `12(W+1) ≤ N`. -/
theorem window_mem' {N W : ℕ} (hN : 12 ≤ N) (hW : 12 * (W + 1) ≤ N) {x : ℝ}
    (hx : x ∈ Set.Icc (((5 * N / 6 - W : ℕ) : ℝ) * π / N)
        (((5 * N / 6 + W : ℕ) : ℝ) * π / N)) :
    3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hWk : W ≤ 5 * N / 6 := by omega
  have h1 : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h2 : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have h1R : 6 * ((5 * N / 6 : ℕ) : ℝ) ≤ 5 * N := by exact_mod_cast h1
  have h2R : 5 * (N : ℝ) < 6 * ((5 * N / 6 : ℕ) : ℝ) + 6 := by exact_mod_cast h2
  have hWR : 12 * ((W : ℝ) + 1) ≤ N := by exact_mod_cast hW
  obtain ⟨hx1, hx2⟩ := hx
  rw [Nat.cast_sub hWk, Nat.cast_add] at *
  constructor
  · refine le_trans ?_ hx1
    rw [le_div_iff₀ hNR]; nlinarith
  · refine hx2.trans ?_
    rw [div_le_iff₀ hNR]; nlinarith

end QOU.Knot.FigureEightVolume
