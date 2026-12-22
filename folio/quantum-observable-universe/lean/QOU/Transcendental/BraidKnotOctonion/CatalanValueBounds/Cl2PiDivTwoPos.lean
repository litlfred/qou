import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.AbsCatalanSubDecimalLt
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 8 of 10: `Cl_2_pi_div_two_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Cl_2_pi_div_two_pos
-/

namespace QOU.Knot
open Real

/-- `Cl₂(π/2) > 0` — the Catalan constant is positive, straight from the
    certified interval (`RAT − 1/24 > 0`). The boundary-exclusion input the
    Borromean B4 extremum analysis needs. -/
theorem Cl_2_pi_div_two_pos : 0 < ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
  have h := abs_Catalan_sub_le
  rw [abs_le] at h
  have hC : ClausenFunctionMathlibFiller.Catalan_constant
      = ClausenFunctionMathlibFiller.Cl_2 (π / 2) := rfl
  rw [hC] at h
  linarith [h.1]
end QOU.Knot
