import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.LineTermConcaveOn

/-!
# `L6a4VolumeMaximum`, step 6 of 11: `hasDerivAt_line`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_line
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

/-- Derivative of the segment volume at `s = 0`. -/
theorem hasDerivAt_line {p x : Pt} (hp : GA p) (hx : GA x) (hp' : Positive p)
    (hx' : Positive x) :
    HasDerivAt (line p x) (∑ t : Fin 8,
      (-Real.log (2 * Real.sin (π * p (3 * t.val))) * (π * (x (3 * t.val) - p (3 * t.val)))
      + -Real.log (2 * Real.sin (π * p (3 * t.val + 1)))
          * (π * (x (3 * t.val + 1) - p (3 * t.val + 1)))
      + -Real.log (2 * Real.sin (π * p (3 * t.val + 2)))
          * (π * (x (3 * t.val + 2) - p (3 * t.val + 2))))) 0 := by
  have : line p x = ∑ t : Fin 8, lineTerm p x t := by
    funext s; simp [line]
  rw [this]
  refine HasDerivAt.sum fun t _ => ?_
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have := hasDerivAt_tetVolLine (lineTerm_sum hp t) (lineTerm_tan hp hx t)
    (segment_subset hp' hx' t h0)
  convert this using 1
  all_goals first | rfl | simp

end QOU.Knot.L6a4VolumeMaximum
