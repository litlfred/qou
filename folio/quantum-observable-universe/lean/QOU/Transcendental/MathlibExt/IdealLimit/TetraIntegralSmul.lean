import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralFive

/-!
# The volume integral when the vertices go to the boundary, step 11 of 21: `tetraIntegral_smul`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_smul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The integral is invariant under the units. -/
theorem tetraIntegral_smul (g : Planeˣ) (a b c e : cone Plane) :
    tetraIntegral (hermCoords (actPt g a)) (hermCoords (actPt g b)) (hermCoords (actPt g c)) (hermCoords (actPt g e)) = tetraIntegral (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords e) := by
  have h := listIntegral_actPt convex_plane (traceInvariants 3 imTr) g (List.ofFn ![a, b, c, e])
  rw [List.map_ofFn] at h
  have h' := (listIntegral_ofFn convex_plane 3 volForm (actPt g ∘ ![a, b, c, e])).symm.trans
    (h.trans (listIntegral_ofFn convex_plane 3 volForm ![a, b, c, e]))
  rw [tetraIntegral_hermCoords, tetraIntegral_hermCoords, ← h']
  congr 1

end MathlibExt.GeneralLinear
