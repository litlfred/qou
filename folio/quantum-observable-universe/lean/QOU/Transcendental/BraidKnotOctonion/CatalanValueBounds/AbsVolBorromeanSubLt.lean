import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.Cl2PiDivTwoPos
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 9 of 10: `abs_Vol_Borromean_sub_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_Vol_Borromean_sub_lt
-/

namespace QOU.Knot
open Real

/-- `|Vol(𝓑₃) − 73277247534 / 10^10| < 2/5` — the Borromean-volume carrier
    `Vol_Borromean = 8·Cl₂(π/2)` meets the `8G` rational approximation.
    (bean qou-8gv9) -/
theorem abs_Vol_Borromean_sub_lt :
    |ClausenFunctionMathlibFiller.Vol_Borromean - (73277247534 : ℝ) / 10 ^ 10| < 2 / 5 := by
  have h := abs_Catalan_sub_le
  rw [abs_le] at h
  have hV : ClausenFunctionMathlibFiller.Vol_Borromean
      = 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := rfl
  have hC : ClausenFunctionMathlibFiller.Catalan_constant
      = ClausenFunctionMathlibFiller.Cl_2 (π / 2) := rfl
  rw [hC] at h
  rw [hV, abs_lt]
  constructor <;> linarith [h.1, h.2]

end QOU.Knot
