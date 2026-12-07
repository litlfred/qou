import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.WedgeSpineNull

/-!
# `OrthoschemeWedgePair`, step 7 of 13: `wedge_fst_pos`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T3 wedge_fst_pos
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- Every point of the wedge has positive abscissa.  Not an extra hypothesis:
`|y| < x tan ψ` forces `x tan ψ > 0`, and `tan ψ > 0` on `(0, π/2)`. -/
theorem wedge_fst_pos {R ψ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2) {w : ℝ × ℝ}
    (hw : w ∈ wedge R ψ) : 0 < w.1 := by
  have htan : 0 < Real.tan ψ := Real.tan_pos_of_pos_of_lt_pi_div_two hψ0 hψ
  have h : 0 < w.1 * Real.tan ψ := lt_of_le_of_lt (abs_nonneg _) hw.2
  by_contra hle
  push_neg at hle
  nlinarith

end QOU.Archimedean.HyperbolicVolume
