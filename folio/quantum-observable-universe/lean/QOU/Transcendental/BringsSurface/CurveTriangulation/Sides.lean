import QOU.Transcendental.BringsSurface.CurveTriangulation.ReCross

/-!
# The sides in terms of the shape

Archimedean step: T3 `sides`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- The side lengths in terms of the point of the standard triangle. -/
theorem sides {P Q : ℂ} (h : P ≠ 0 ∨ Q ≠ 0) :
    2 * ‖P‖ = perim P Q * (fold P Q 1 + fold P Q 2) ∧ 2 * ‖Q‖ = perim P Q * (fold P Q 0 + fold P Q 2) ∧
      2 * ‖P - Q‖ = perim P Q * (fold P Q 0 + fold P Q 1) := by
  have hS := (perim_pos h).ne'
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp only [fold, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    field_simp; ring

end QOU.Brings.TriangleFold
