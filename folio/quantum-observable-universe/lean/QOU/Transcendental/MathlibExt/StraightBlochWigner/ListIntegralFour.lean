import QOU.Transcendental.MathlibExt.StraightBlochWigner.HermCoordsActPtBasePt

/-!
# The straight class on two by two matrices, step 7 of 9: `listIntegral_four`

The overview is in `QOU.Transcendental.MathlibExt.StraightBlochWigner`.

Archimedean step: T3 `MathlibExt.GeneralLinear.listIntegral_four`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

attribute [local instance] PlaneConfiguration.leftMul

/-- The integral over the simplex of four moved base points, in coordinates. -/
theorem listIntegral_four (g₀ g₁ g₂ g₃ : Planeˣ) (n : ℕ) :
    listIntegral convex_plane 3 volForm [actPt g₀ (basePt n), actPt g₁ (basePt n), actPt g₂ (basePt n), actPt g₃ (basePt n)] =
      tetraIntegral (rankOne (colVec (g₀ : Plane) 0) + cornerScale n ^ 2 • rankOne (colVec (g₀ : Plane) 1)) (rankOne (colVec (g₁ : Plane) 0) + cornerScale n ^ 2 • rankOne (colVec (g₁ : Plane) 1))
        (rankOne (colVec (g₂ : Plane) 0) + cornerScale n ^ 2 • rankOne (colVec (g₂ : Plane) 1)) (rankOne (colVec (g₃ : Plane) 0) + cornerScale n ^ 2 • rankOne (colVec (g₃ : Plane) 1)) := by
  rw [← hermCoords_actPt_basePt, ← hermCoords_actPt_basePt, ← hermCoords_actPt_basePt, ← hermCoords_actPt_basePt, tetraIntegral_hermCoords]
  exact listIntegral_ofFn convex_plane 3 volForm ![_, _, _, _]

end MathlibExt.GeneralLinear
