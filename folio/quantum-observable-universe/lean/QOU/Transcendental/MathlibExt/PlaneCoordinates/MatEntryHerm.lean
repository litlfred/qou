import QOU.Transcendental.MathlibExt.PlaneCoordinates.PlaneExt

/-!
# Operators on the plane in coordinates, step 9 of 12: `matEntry_herm`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.matEntry_herm`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The real coordinates of a self-adjoint operator. -/
noncomputable def hermCoords : Herm Plane →ₗ[ℝ] Fin 4 → ℝ where
  toFun a := ![(matEntry a 0 0).re, (matEntry a 1 1).re, (matEntry a 0 1).re, (matEntry a 0 1).im]
  map_add' a b := by
    funext i
    fin_cases i <;> simp [matEntry_add]
  map_smul' r a := by
    funext i
    fin_cases i <;> simp [matEntry_smul]

/-- The entries of a hermitian operator in the four real coordinates. -/
theorem matEntry_herm (a : Herm Plane) : matEntry a 0 0 = (hermCoords a 0 : ℂ) ∧ matEntry a 1 1 = (hermCoords a 1 : ℂ) ∧
    matEntry a 0 1 = hermCoords a 2 + hermCoords a 3 * Complex.I ∧ matEntry a 1 0 = hermCoords a 2 - hermCoords a 3 * Complex.I := by
  have h (i j : Fin 2) : star (matEntry a j i) = matEntry a i j := by
    rw [← matEntry_star]
    exact congrArg (fun x => matEntry x i j) a.2
  have e0 : hermCoords a 0 = (matEntry a 0 0).re := rfl
  have e1 : hermCoords a 1 = (matEntry a 1 1).re := rfl
  have e2 : hermCoords a 2 = (matEntry a 0 1).re := rfl
  have e3 : hermCoords a 3 = (matEntry a 0 1).im := rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [e0]; exact (Complex.conj_eq_iff_re.1 (h 0 0)).symm
  · rw [e1]; exact (Complex.conj_eq_iff_re.1 (h 1 1)).symm
  · rw [e2, e3]; exact (Complex.re_add_im _).symm
  · rw [← h 1 0, e2, e3]
    apply Complex.ext <;> simp

end MathlibExt.GeneralLinear
