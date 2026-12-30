import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.DerivLineZero

/-!
# `L6a4VolumeMaximum`, step 10 of 11: `vol_le_regularOctahedron`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 vol_le_regularOctahedron
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

/-- **Existence: the octahedron point maximises the L6a4 volume** on the open
polytope. -/
theorem vol_le_regularOctahedron {x : Pt} (hx : GA x) (hx' : Positive x) :
    vol x ≤ vol regularOctahedron := by
  have hp := GA_regularOctahedron
  have hp' : Positive regularOctahedron := by
    intro i _; unfold regularOctahedron; split_ifs <;> norm_num
  have hcon : ConcaveOn ℝ (Icc 0 1) (line regularOctahedron x) := by
    have := QOU.MathlibExt.ConcaveOn.sum Finset.univ (convex_Icc (0:ℝ) 1)
      (fun t _ => lineTerm_concaveOn hp hx hp' hx' t)
    first | exact this | (convert this using 1; funext s; simp [line])
  have hd := deriv_line_zero hx hx'
  have hsl := hcon.slope_le_deriv ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ zero_lt_one
    hd.differentiableAt
  rw [hd.deriv, slope_def_field] at hsl
  rw [← line_one regularOctahedron x, ← line_zero regularOctahedron x]
  linarith [hsl]

end QOU.Knot.L6a4VolumeMaximum
