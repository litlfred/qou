import QOU.Transcendental.BraidKnotOctonion.FigureEightTriangulation.FigureEightTriangulationVolume

/-!
# The figure-eight ideal triangulation: every item in one theorem

The shape `w = e^{iπ/3}` satisfies `w³ = -1` and `w² - w + 1 = 0`. From these, `1/(1 - w) = w` and
`1 - 1/w = w`, so all three dihedral angles are `π/3`, and the two edge equations hold.

Archimedean step: T3 figure_eight_triangulation_every_item
-/

namespace QOU.Knot.FigureEightTri

open Real Complex QOU.Archimedean

/-- **Every item of the figure-eight triangulation statement**: the relations for `w`, the dihedral
angles of the two tetrahedra, the two edge equations, and the volume `2 Cl₂(π/3)`. -/
theorem figure_eight_triangulation_every_item :
    w = Complex.exp (((π / 3 : ℝ) : ℂ) * Complex.I) ∧ w ^ 3 = -1 ∧ w ^ 2 - w + 1 = 0 ∧
    (∀ i, (figureEightTriangulation.tet i).shape = w ∧
      (figureEightTriangulation.tet i).angle₁ = π / 3 ∧
      (figureEightTriangulation.tet i).angle₂ = π / 3 ∧
      (figureEightTriangulation.tet i).angle₃ = π / 3) ∧
    w ^ 4 * (1 / (1 - w)) ^ 2 = 1 ∧ ((1 / (1 - w)) * (1 - 1 / w) ^ 2) ^ 2 = 1 ∧
    figureEightTriangulation.volume = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) ∧
    figureEightTriangulation.volume = QOU.Knot.FigureEightVolume.VOL_4_1 := by
  have h := w_sq_sub
  have e2 : 1 / (1 - w) = w :=
    (eq_div_of_mul_eq (fun h0 => by
      have h1 : w = 1 := (sub_eq_zero.mp h0).symm
      rw [h1] at h; norm_num at h) (by linear_combination -h)).symm
  have e3 : 1 - 1 / w = w := by
    have h0 : w ≠ 0 := fun h0 => by rw [h0] at h; norm_num at h
    rw [sub_eq_iff_eq_add, ← sub_eq_iff_eq_add', eq_div_iff h0]
    linear_combination -h
  have a1 : w.arg = π / 3 := regularTet_angle₁
  refine ⟨rfl, w_cube, h, fun _ => ⟨rfl, a1, ?_, ?_⟩, ?_, ?_, figureEightTriangulation_volume,
    figureEightTriangulation_volume⟩
  · change (1 / (1 - w)).arg = π / 3
    rw [e2, a1]
  · change (1 - 1 / w).arg = π / 3
    rw [e3, a1]
  · rw [e2]; linear_combination (w ^ 3 - 1) * w_cube
  · rw [e2, e3]; linear_combination (w ^ 3 - 1) * w_cube

end QOU.Knot.FigureEightTri
