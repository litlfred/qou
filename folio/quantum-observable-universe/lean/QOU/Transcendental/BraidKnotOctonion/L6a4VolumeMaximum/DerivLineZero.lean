import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.LogTwoSinHalf

/-!
# `L6a4VolumeMaximum`, step 9 of 11: `deriv_line_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 deriv_line_zero
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

/-- **First-order condition.** At the octahedron point the derivative along every
feasible direction vanishes — a linear combination of the gluing equations. -/
theorem deriv_line_zero {x : Pt} (hx : GA x) (hx' : Positive x) :
    HasDerivAt (line regularOctahedron x) 0 0 := by
  have hp := GA_regularOctahedron
  have hp' : Positive regularOctahedron := by
    intro i _; unfold regularOctahedron; split_ifs <;> norm_num
  have h := hasDerivAt_line hp hx hp' hx'
  convert h using 1
  simp only [Fin.sum_univ_eight, Fin.val_zero, Fin.val_one, Fin.val_two]
  norm_num [regularOctahedron, log_two_sin_quarter, log_two_sin_half]
  linear_combination
    (π * Real.log 2 / 2) * (hx.tet0 + hx.tet1 + hx.tet2 + hx.tet3 + hx.tet4 + hx.tet5
      + hx.tet6 + hx.tet7) + (π * Real.log 2 / 4) * (hx.edge1 + hx.edge2 + hx.edge5 + hx.edge6)

end QOU.Knot.L6a4VolumeMaximum
