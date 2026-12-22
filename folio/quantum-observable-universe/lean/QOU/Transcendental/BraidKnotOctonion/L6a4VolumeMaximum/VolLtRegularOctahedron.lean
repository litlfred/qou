import QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum.VolLeRegularOctahedron

/-!
# `L6a4VolumeMaximum`, step 11 of 11: `vol_lt_regularOctahedron`

Split from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum` so that each module carries one archimedean step.
The file's overview is in `L6a4VolumeMaximum.lean`. Statement and proof unchanged.

Archimedean step: T3 vol_lt_regularOctahedron
-/

namespace QOU.Knot.L6a4VolumeMaximum
open Real Set QOU.Knot.Rivin QOU.Knot.L6a4AngleStructure

/-- **Uniqueness: any feasible point that moves some tetrahedron has strictly smaller
volume.** "Moves tetrahedron `t`" is stated on its first two angles; the third is
then forced by the tetrahedron sum. -/
theorem vol_lt_regularOctahedron {x : Pt} (hx : GA x) (hx' : Positive x) (t : Fin 8)
    (ht : x (3 * t.val) ≠ regularOctahedron (3 * t.val)
      ∨ x (3 * t.val + 1) ≠ regularOctahedron (3 * t.val + 1)) :
    vol x < vol regularOctahedron := by
  have hp := GA_regularOctahedron
  have hp' : Positive regularOctahedron := by
    intro i _; unfold regularOctahedron; split_ifs <;> norm_num
  have hne : ¬(π * (x (3 * t.val) - regularOctahedron (3 * t.val)) = 0
      ∧ π * (x (3 * t.val + 1) - regularOctahedron (3 * t.val + 1)) = 0) := by
    rintro ⟨h1, h2⟩
    rcases mul_eq_zero.1 h1 with h | h
    · exact pi_ne_zero h
    rcases mul_eq_zero.1 h2 with h' | h'
    · exact pi_ne_zero h'
    rcases ht with ht | ht
    · exact ht (sub_eq_zero.1 h)
    · exact ht (sub_eq_zero.1 h')
  have hstrict : StrictConcaveOn ℝ (Icc 0 1) (line regularOctahedron x) := by
    have := QOU.MathlibExt.StrictConcaveOn.sum_of_mem (Finset.mem_univ t)
      (convex_Icc (0:ℝ) 1)
      ((strictConcaveOn_tetVolLine (lineTerm_sum hp t) (lineTerm_tan hp hx t) hne).subset
        (segment_subset hp' hx' t) (convex_Icc 0 1))
      (fun i _ _ => lineTerm_concaveOn hp hx hp' hx' i)
    simpa [line, lineTerm] using this
  have hd := deriv_line_zero hx hx'
  have hsl := hstrict.slope_lt_deriv ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ zero_lt_one
    hd.differentiableAt
  rw [hd.deriv, slope_def_field] at hsl
  rw [← line_one regularOctahedron x, ← line_zero regularOctahedron x]
  linarith [hsl]

end QOU.Knot.L6a4VolumeMaximum
