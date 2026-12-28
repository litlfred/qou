import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralHermCoords

/-!
# The volume integral when the vertices go to the boundary, step 10 of 21: `tetraIntegral_five`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_five`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The five-term relation, from Stokes and the closedness of the volume form. -/
theorem tetraIntegral_five (a b c e f : cone Plane) :
    tetraIntegral (hermCoords b) (hermCoords c) (hermCoords e) (hermCoords f) - tetraIntegral (hermCoords a) (hermCoords c) (hermCoords e) (hermCoords f) + tetraIntegral (hermCoords a) (hermCoords b) (hermCoords e) (hermCoords f) -
      tetraIntegral (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords f) + tetraIntegral (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords e) = 0 := by
  have h := simplexIntegral_d convex_plane 3 ![a, b, c, e, f] volForm
  rw [show d volForm = 0 from d_invForm _, map_zero, Fin.sum_univ_five] at h
  have e0 : (0 : Fin 5).removeNth ![a, b, c, e, f] = ![b, c, e, f] := by funext j; fin_cases j <;> rfl
  have e1 : (1 : Fin 5).removeNth ![a, b, c, e, f] = ![a, c, e, f] := by funext j; fin_cases j <;> rfl
  have e2 : (2 : Fin 5).removeNth ![a, b, c, e, f] = ![a, b, e, f] := by funext j; fin_cases j <;> rfl
  have e3 : (3 : Fin 5).removeNth ![a, b, c, e, f] = ![a, b, c, f] := by funext j; fin_cases j <;> rfl
  have e4 : (4 : Fin 5).removeNth ![a, b, c, e, f] = ![a, b, c, e] := by funext j; fin_cases j <;> rfl
  rw [e0, e1, e2, e3, e4, ← tetraIntegral_hermCoords, ← tetraIntegral_hermCoords, ← tetraIntegral_hermCoords, ← tetraIntegral_hermCoords, ← tetraIntegral_hermCoords] at h
  have p1 : ((-1 : ℤ) ^ ((0 : Fin 5) : ℕ)) = 1 := rfl
  have p2 : ((-1 : ℤ) ^ ((1 : Fin 5) : ℕ)) = -1 := rfl
  have p3 : ((-1 : ℤ) ^ ((2 : Fin 5) : ℕ)) = 1 := rfl
  have p4 : ((-1 : ℤ) ^ ((3 : Fin 5) : ℕ)) = -1 := rfl
  have p5 : ((-1 : ℤ) ^ ((4 : Fin 5) : ℕ)) = 1 := rfl
  rw [p1, p2, p3, p4, p5] at h
  simp only [one_smul, neg_smul] at h
  linarith

end MathlibExt.GeneralLinear
