import QOU.Transcendental.BringsSurface.CurveTriangulation.FoldMem

/-!
# Perimeter and area under scaling

Archimedean step: T3 `perim_area_smul`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- Scaling by `c` multiplies the perimeter by `‖c‖` and the area by `‖c‖²`. -/
theorem perim_area_smul (c P Q : ℂ) : perim (c * P) (c * Q) = ‖c‖ * perim P Q ∧
    area (c * P) (c * Q) = ‖c‖ ^ 2 * area P Q := by
  constructor
  · simp only [perim, ← mul_sub, norm_mul]; ring
  have : c * P * conj (c * Q) = ((‖c‖ ^ 2 : ℝ) : ℂ) * (P * conj Q) := by
    rw [map_mul, ← normSq_eq_norm_sq, ← mul_conj]; ring
  rw [area, this, im_ofReal_mul, area]

end QOU.Brings.TriangleFold
