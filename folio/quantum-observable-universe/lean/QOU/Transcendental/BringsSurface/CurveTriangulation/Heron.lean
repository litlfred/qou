import QOU.Transcendental.BringsSurface.CurveTriangulation.Sides

/-!
# Heron's formula

Archimedean step: T3 `heron`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- **Heron's formula.** -/
theorem heron {P Q : ℂ} (h : P ≠ 0 ∨ Q ≠ 0) :
    4 * area P Q ^ 2 = perim P Q ^ 4 * (fold P Q 0 * fold P Q 1 * fold P Q 2) := by
  have hS := (perim_pos h).ne'
  have h1 := re_cross P Q
  have h2 : (P * conj Q).re ^ 2 + area P Q ^ 2 = ‖P‖ ^ 2 * ‖Q‖ ^ 2 := by
    simp only [area, ← normSq_eq_norm_sq, normSq_apply, mul_re, mul_im, conj_re, conj_im]; ring
  have h3 : 4 * area P Q ^ 2 =
      4 * (‖P‖ ^ 2 * ‖Q‖ ^ 2) - (‖P‖ ^ 2 + ‖Q‖ ^ 2 - ‖P - Q‖ ^ 2) ^ 2 := by
    rw [← h1, ← h2]; ring
  rw [h3]
  simp only [fold, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  field_simp
  unfold perim; ring

end QOU.Brings.TriangleFold
