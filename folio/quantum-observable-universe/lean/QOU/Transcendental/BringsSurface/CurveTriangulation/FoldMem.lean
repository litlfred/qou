import QOU.Transcendental.BringsSurface.CurveTriangulation.PerimPos

/-!
# The shape is a point of the standard triangle

Archimedean step: T3 `fold_mem`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- The three excesses of a triangle over its perimeter are weights. -/
theorem fold_mem {P Q : ℂ} (h : P ≠ 0 ∨ Q ≠ 0) : fold P Q ∈ stdSimplex ℝ (Fin 3) := by
  have hS := perim_pos h
  have h1 : ‖P‖ ≤ ‖Q‖ + ‖P - Q‖ := by simpa [add_comm] using norm_le_norm_add_norm_sub' P Q
  have h2 : ‖Q‖ ≤ ‖P‖ + ‖P - Q‖ := by simpa [norm_sub_rev, add_comm] using norm_le_norm_add_norm_sub' Q P
  have h3 : ‖P - Q‖ ≤ ‖P‖ + ‖Q‖ := norm_sub_le P Q
  refine ⟨fun i => ?_, ?_⟩
  · fin_cases i <;> exact div_nonneg (by linarith) hS.le
  · simp only [fold, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    rw [← add_div, ← add_div, div_eq_one_iff_eq hS.ne', perim]; ring

end QOU.Brings.TriangleFold
