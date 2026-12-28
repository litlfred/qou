import QOU.Transcendental.BringsSurface.CurveTriangulation.PerimAreaSmul

/-!
# The shape is unchanged by scaling

Archimedean step: T3 `fold_smul`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- Similar triangles have the same shape. -/
theorem fold_smul {c : ℂ} (hc : c ≠ 0) (P Q : ℂ) : fold (c * P) (c * Q) = fold P Q := by
  have h := norm_ne_zero_iff.2 hc
  simp only [fold, (perim_area_smul c P Q).1, ← mul_sub, norm_mul]
  simp only [← mul_add]
  simp only [← mul_sub, mul_div_mul_left _ _ h]

end QOU.Brings.TriangleFold
