import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.AbsLogWhiteheadTermSubMainLe

/-!
# `WhiteheadSharpBand`, step 3 of 24: `sin_reflect`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 sin_reflect
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 2 — the `U_q(su₂)` structure: exact ratio and exact symmetry -/

/-- The grid factor `2 sin(jπ/N)`. -/
theorem sin_reflect {M j : ℕ} (hj : j ≤ 2 * M + 1) :
    Real.sin ((((2 * M + 1) - j : ℕ) : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)))
      = Real.sin ((j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) := by
  have hNpos : (0:ℝ) < ((2 * M + 1 : ℕ) : ℝ) := by positivity
  rw [Nat.cast_sub hj]
  have : (((2 * M + 1 : ℕ) : ℝ) - j) * (π / ((2 * M + 1 : ℕ) : ℝ))
      = π - (j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)) := by
    field_simp
  rw [this, Real.sin_pi_sub]

end QOU.Knot.FigureEightVolume
