import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 1 of 10: `catalan_eq_tsum`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 catalan_eq_tsum
-/

namespace QOU.Knot

open Real

/-- The `k`-th term of the `Cl₂(π/2)` (Catalan) Fourier series. -/
noncomputable def catTerm (k : ℕ) : ℝ :=
  Real.sin (((k : ℝ) + 1) * (π / 2)) / ((k : ℝ) + 1) ^ 2

theorem catalan_eq_tsum :
    ClausenFunctionMathlibFiller.Catalan_constant = ∑' k, catTerm k := rfl
end QOU.Knot
