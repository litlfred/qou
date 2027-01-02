import QOU.Transcendental.BringsSurface.CurveTriangulation.ContinuousShapeOrient

/-!
# Heron's formula on the curve

Archimedean step: T3 `heron_shape`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- **Heron's formula on the curve.** -/
theorem heron_shape {v : Fin 5 → ℂ} (h : IsB v) (hv : v ≠ 0) :
    4 * orient v ^ 2 = shape v 0 * shape v 1 * shape v 2 := by
  have h1 := heron (h.forms_ne hv)
  have h2 := (perim_pos (h.forms_ne hv)).ne'
  rw [orient, shape, div_pow, ← mul_div_assoc, h1]
  field_simp

end QOU.Brings.CurveChambers
