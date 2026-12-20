import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.CatS24Eq
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 6 of 10: `abs_Catalan_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_Catalan_sub_le
-/

namespace QOU.Knot
open Real

/-- **Certified bound on the Catalan constant.** The exact rational 24-term
    partial sum approximates `G = Cl₂(π/2)` within `1/24`. -/
theorem abs_Catalan_sub_le :
    |ClausenFunctionMathlibFiller.Catalan_constant
      - (102476291858462752 / 111983464450883025 : ℝ)| ≤ 1 / 24 := by
  have hsplit := summable_catTerm.sum_add_tsum_nat_add 24
  rw [catalan_eq_tsum, ← hsplit, catS24_eq, add_sub_cancel_left]
  exact cat_tail_le
end QOU.Knot
