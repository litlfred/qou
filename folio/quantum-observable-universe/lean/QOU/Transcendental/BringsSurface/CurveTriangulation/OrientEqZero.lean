import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsFundamental

/-!
# The orientation vanishes on the sides

Archimedean step: T3 `IsModel.orient_eq_zero`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The orientation vanishes on the sides of the triangle. -/
theorem IsModel.orient_eq_zero (h : IsModel E) {x : X} (h0 : shape (E x) 0 * shape (E x) 1 * shape (E x) 2 = 0) : orient (E x) = 0 := by
  have := heron_shape (h.isB x) (h.ne x)
  rw [h0] at this
  exact pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (by linarith)

end QOU.Brings.CurveChambers
