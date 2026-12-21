import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.AbsCatalanSubLe
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 7 of 10: `abs_Catalan_sub_decimal_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_Catalan_sub_decimal_lt
-/

namespace QOU.Knot
open Real

/-- `|G − 9159655942 / 10^10| < 1/20` — the Catalan carrier meets its standard
    10-digit rational approximation. -/
theorem abs_Catalan_sub_decimal_lt :
    |ClausenFunctionMathlibFiller.Catalan_constant - (9159655942 : ℝ) / 10 ^ 10| < 1 / 20 := by
  have h := abs_Catalan_sub_le
  rw [abs_le] at h
  rw [abs_lt]
  constructor <;> linarith [h.1, h.2]
end QOU.Knot
