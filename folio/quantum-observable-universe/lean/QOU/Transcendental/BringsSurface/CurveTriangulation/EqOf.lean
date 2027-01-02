import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsSymmetries

/-!
# Points with the same coordinate line

Archimedean step: T3 `IsModel.eq_of`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- Two points whose coordinates are multiples of one vector agree. -/
theorem IsModel.eq_of (h : IsModel E) {x y : X} {v : Fin 5 → ℂ} {c d : ℂ} (hd : d ≠ 0)
    (hx : E x = c • v) (hy : E y = d • v) : x = y :=
  h.inj x y (c / d) (by rw [hx, hy, smul_smul, div_mul_cancel₀ _ hd])

end QOU.Brings.CurveChambers
