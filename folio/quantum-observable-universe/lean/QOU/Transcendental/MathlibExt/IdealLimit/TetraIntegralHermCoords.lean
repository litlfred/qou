import QOU.Transcendental.MathlibExt.IdealLimit.ConvexPlane

/-!
# The volume integral when the vertices go to the boundary, step 9 of 21: `tetraIntegral_hermCoords`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_hermCoords`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The integral of the volume form, as a function of the coordinates of the vertices. -/
noncomputable def tetraIntegral (x y z w : Fin 4 → ℝ) : ℝ := 6 * det4 x y z w * cubeVolume (vertexValues ![x, y, z, w])

/-- The integral of the volume form over a straight simplex, in coordinates. -/
theorem tetraIntegral_hermCoords (a b c e : cone Plane) :
    tetraIntegral (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords e) = simplexIntegral convex_plane 3 ![a, b, c, e] volForm := by
  rw [simplexIntegral_volForm]
  have : (fun i => hermCoords ((![a, b, c, e] : Fin 4 → cone Plane) i)) = ![hermCoords a, hermCoords b, hermCoords c, hermCoords e] := by
    funext i; fin_cases i <;> rfl
  rw [this]; rfl

end MathlibExt.GeneralLinear
