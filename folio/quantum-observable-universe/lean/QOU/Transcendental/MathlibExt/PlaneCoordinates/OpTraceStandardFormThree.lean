import QOU.Transcendental.MathlibExt.PlaneCoordinates.MatEntryHerm

/-!
# Operators on the plane in coordinates, step 10 of 12: `opTrace_standardForm_three`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.opTrace_standardForm_three`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The entries in the order `00, 11, 01, 10`. -/
noncomputable def entryVec (a : Plane) : Fin 4 → ℂ := ![matEntry a 0 0, matEntry a 1 1, matEntry a 0 1, matEntry a 1 0]

/-- The trace of the standard three-form as an alternating sum over the six orders. -/
theorem opTrace_standardForm_three (v : Fin 3 → Plane) :
    opTrace (standardForm ℝ Plane 3 v) = 3 * tr3 (entryVec (v 0)) (entryVec (v 1)) (entryVec (v 2)) := by
  have h : standardForm ℝ Plane 3 v = v 0 * (v 1 * v 2 - v 2 * v 1) - v 1 * (v 0 * v 2 - v 2 * v 0) +
      v 2 * (v 0 * v 1 - v 1 * v 0) := by
    rw [standardForm_succ, Fin.sum_univ_three]
    simp only [standardForm_succ, standardForm_zero, Function.comp_apply]
    simp [Fin.succAbove, sub_eq_add_neg]
  have hs (a b : Plane) (i j : Fin 2) : matEntry (a - b) i j = matEntry a i j - matEntry b i j := rfl
  rw [h, opTrace_eq]
  simp only [matEntry_add, hs, matEntry_mul, tr3, entryVec, Matrix.cons_val]
  ring

end MathlibExt.GeneralLinear
