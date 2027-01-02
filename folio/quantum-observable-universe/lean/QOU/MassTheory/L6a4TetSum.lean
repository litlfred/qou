import ToricConicOpt.L6a4AngleStructure

/-!
# The eight tetrahedron sums of an L6a4 angle structure

A feasible point `x` of the L6a4 (Borromean rings) gluing equations `GA x` has the three
angles of each of its eight tetrahedra summing to `1` (in `π`-units). `tet_sum` states
the eight fields `tet0`, …, `tet7` of `GA` as one statement indexed by `Fin 8`. It is
algebra on the gluing data; the volume maximisation that uses it is in
`QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum`.
-/

namespace QOU.Knot.L6a4AngleStructure

/-- Per-tetrahedron sums, for any feasible point. -/
theorem tet_sum {x : Pt} (h : GA x) (t : Fin 8) :
    x (3 * t.val) + x (3 * t.val + 1) + x (3 * t.val + 2) = 1 := by
  fin_cases t
  · exact h.tet0
  · exact h.tet1
  · exact h.tet2
  · exact h.tet3
  · exact h.tet4
  · exact h.tet5
  · exact h.tet6
  · exact h.tet7

end QOU.Knot.L6a4AngleStructure
