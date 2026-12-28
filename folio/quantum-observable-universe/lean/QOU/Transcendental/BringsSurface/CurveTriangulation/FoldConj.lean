import QOU.Transcendental.BringsSurface.CurveTriangulation.FoldSmul

/-!
# The shape and the area of the mirror image

Archimedean step: T3 `fold_conj`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- Complex conjugation keeps the perimeter and the shape and changes the sign of the area. -/
theorem fold_conj (P Q : ℂ) : perim (conj P) (conj Q) = perim P Q ∧ fold (conj P) (conj Q) = fold P Q ∧
    area (conj P) (conj Q) = -area P Q := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [perim, ← map_sub, RCLike.norm_conj]
  · simp only [fold, perim, ← map_sub, RCLike.norm_conj]
  · simp only [area, ← map_mul, conj_im]

end QOU.Brings.TriangleFold
