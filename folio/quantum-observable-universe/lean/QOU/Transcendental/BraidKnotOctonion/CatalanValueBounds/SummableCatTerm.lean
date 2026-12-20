import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.CatalanEqTsum
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.NormCatTermLe
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 3 of 10: `summable_catTerm`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_catTerm
-/

namespace QOU.Knot
open Real

theorem summable_catTerm : Summable catTerm :=
  Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    norm_catTerm_le summable_one_div_add_one_sq)
end QOU.Knot
