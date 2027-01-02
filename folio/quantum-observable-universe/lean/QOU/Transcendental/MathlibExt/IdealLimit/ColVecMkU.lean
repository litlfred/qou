import QOU.Transcendental.MathlibExt.IdealLimit.MatEntryMkP

/-!
# The volume integral when the vertices go to the boundary, step 2 of 21: `colVec_mkU`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.colVec_mkU`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The unit with given columns. -/
noncomputable def mkU (v w : Fin 2 → ℂ) (h : area v w ≠ 0) : Planeˣ where
  val := mkP fun i j => ![v i, w i] j
  inv := mkP fun i j => (area v w)⁻¹ * ![![w 1, -w 0], ![-v 1, v 0]] i j
  val_inv := plane_ext fun i j => by
    rw [matEntry_mul, matEntry_one, matEntry_mkP, matEntry_mkP, matEntry_mkP, matEntry_mkP]
    unfold area at *
    fin_cases i <;> fin_cases j <;> simp <;> field_simp <;> ring
  inv_val := plane_ext fun i j => by
    rw [matEntry_mul, matEntry_one, matEntry_mkP, matEntry_mkP, matEntry_mkP, matEntry_mkP]
    unfold area at *
    fin_cases i <;> fin_cases j <;> simp <;> field_simp <;> ring

/-- A column of an operator. -/
noncomputable def colVec (a : Plane) (j : Fin 2) : Fin 2 → ℂ := fun i => matEntry a i j

/-- The first column of the unit with given columns. -/
theorem colVec_mkU (v w : Fin 2 → ℂ) (h : area v w ≠ 0) : colVec (mkU v w h : Plane) 0 = v := funext fun i => matEntry_mkP _ i 0

end MathlibExt.GeneralLinear
