import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41

/-!
# `FigureEightComplexVolume`, step 6 of 13: `nzPoly₄₁_no_u3`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- **No u³ rung for the concrete leading form** (via the proved
    `NeumannZagierParity.no_cubic_rung`): the classical potential's cubic
    coefficient vanishes. -/
theorem nzPoly₄₁_no_u3 : nzPoly₄₁.coeff 3 = 0 := by
  have h := QOU.Knot.NeumannZagierParity.no_cubic_rung ℝ
  simpa using h

end QOU.Knot.FigureEightComplexVolume
