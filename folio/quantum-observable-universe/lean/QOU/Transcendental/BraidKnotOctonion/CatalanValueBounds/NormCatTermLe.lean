import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.CatalanEqTsum
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 2 of 10: `norm_catTerm_le`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_catTerm_le
-/

namespace QOU.Knot
open Real

theorem norm_catTerm_le (k : ℕ) : ‖catTerm k‖ ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  unfold catTerm
  rw [norm_div, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hk]
  gcongr
  exact abs_le.mpr ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩
end QOU.Knot
