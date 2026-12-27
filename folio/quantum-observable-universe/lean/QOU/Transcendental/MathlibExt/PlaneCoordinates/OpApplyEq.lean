import MathlibExt.PlaneForms
import QOU.Transcendental.MathlibExt.StraightTraceClass
import QOU.Transcendental.MathlibExt.RealPointsTrace

/-!
# Operators on the plane in coordinates, step 1 of 12: `op_apply_eq`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.op_apply_eq`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The algebra of operators of `ℂ²`. -/
abbrev Plane : Type := EndAlgebra ℂ (Fin 2)

/-- The entries of an operator. -/
noncomputable def matEntry (a : Plane) (i j : Fin 2) : ℂ := op a (EuclideanSpace.single j 1) i

/-- An operator on the plane is given by its matrix entries. -/
theorem op_apply_eq (a : Plane) (x : EuclideanSpace ℂ (Fin 2)) (i : Fin 2) :
    op a x i = matEntry a i 0 * x 0 + matEntry a i 1 * x 1 := by
  have h : x = x 0 • EuclideanSpace.single 0 1 + x 1 • EuclideanSpace.single 1 1 := by
    refine PiLp.ext fun j => ?_
    fin_cases j <;> simp
  conv_lhs => rw [h, map_add, map_smul, map_smul]
  simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, matEntry]
  ring

end MathlibExt.GeneralLinear
