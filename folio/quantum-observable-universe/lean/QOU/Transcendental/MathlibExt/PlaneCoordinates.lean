import QOU.Transcendental.MathlibExt.PlaneCoordinates.OpTraceStandardFormInv

/-!
# Operators on the plane in coordinates

The matrix entries of operators on `ℂ²`, the four real coordinates of a hermitian operator, and the
value of the standard three-form as a determinant.

Archimedean step: T3 `MathlibExt.GeneralLinear.det4_entryVec`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The alternating trace of `x⁻¹v₀, x⁻¹v₁, x⁻¹v₂`, times the square of the determinant of `x`, is a `4 × 4` determinant. -/
theorem det4_entryVec (a b c e : Herm Plane) : det4 (entryVec a) (entryVec b) (entryVec c) (entryVec e) =
    -2 * Complex.I * (det4 (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords e) : ℝ) := by
  obtain ⟨a0, a1, a2, a3⟩ := matEntry_herm a
  obtain ⟨b0, b1, b2, b3⟩ := matEntry_herm b
  obtain ⟨c0, c1, c2, c3⟩ := matEntry_herm c
  obtain ⟨e0, e1, e2, e3⟩ := matEntry_herm e
  have ha : entryVec a = ![(hermCoords a 0 : ℂ), hermCoords a 1, hermCoords a 2 + hermCoords a 3 * Complex.I, hermCoords a 2 - hermCoords a 3 * Complex.I] := by
    rw [entryVec, a0, a1, a2, a3]
  have hb : entryVec b = ![(hermCoords b 0 : ℂ), hermCoords b 1, hermCoords b 2 + hermCoords b 3 * Complex.I, hermCoords b 2 - hermCoords b 3 * Complex.I] := by
    rw [entryVec, b0, b1, b2, b3]
  have hc : entryVec c = ![(hermCoords c 0 : ℂ), hermCoords c 1, hermCoords c 2 + hermCoords c 3 * Complex.I, hermCoords c 2 - hermCoords c 3 * Complex.I] := by
    rw [entryVec, c0, c1, c2, c3]
  have he : entryVec e = ![(hermCoords e 0 : ℂ), hermCoords e 1, hermCoords e 2 + hermCoords e 3 * Complex.I, hermCoords e 2 - hermCoords e 3 * Complex.I] := by
    rw [entryVec, e0, e1, e2, e3]
  rw [ha, hb, hc, he]
  simp only [det4, Matrix.cons_val]
  push_cast
  ring

end MathlibExt.GeneralLinear
