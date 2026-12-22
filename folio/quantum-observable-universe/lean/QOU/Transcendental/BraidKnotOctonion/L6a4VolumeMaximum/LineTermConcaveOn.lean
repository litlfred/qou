import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.LineTermTan

/-!
# `L6a4VolumeMaximum`, step 5 of 11: `lineTerm_concaveOn`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 lineTerm_concaveOn
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

/-- Each tetrahedron's piece is concave on the segment. -/
theorem lineTerm_concaveOn {p x : Pt} (hp : GA p) (hx : GA x) (hp' : Positive p)
    (hx' : Positive x) (t : Fin 8) : ConcaveOn ℝ (Icc 0 1) (lineTerm p x t) := by
  by_cases h : π * (x (3 * t.val) - p (3 * t.val)) = 0
      ∧ π * (x (3 * t.val + 1) - p (3 * t.val + 1)) = 0
  · have htan := lineTerm_tan hp hx t
    have hw : π * (x (3 * t.val + 2) - p (3 * t.val + 2)) = 0 := by linarith [h.1, h.2]
    have hc : lineTerm p x t = fun _ => lineTerm p x t 0 := by
      funext s
      simp only [lineTerm, tetVolLine, h.1, h.2, hw, mul_zero]
    rw [hc]; exact concaveOn_const _ (convex_Icc 0 1)
  · exact ((strictConcaveOn_tetVolLine (lineTerm_sum hp t) (lineTerm_tan hp hx t) h).subset
      (segment_subset hp' hx' t) (convex_Icc 0 1)).concaveOn

end QOU.Knot.L6a4VolumeMaximum
