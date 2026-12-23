import QOU.MathlibExt.SingularPi.ExistsPiIso

/-!
# Homotopy groups by cubes and by simplices

`TopCat.piIso`: the homotopy group `π_(n+1)(X, x)`, defined with cubes, is isomorphic to the homotopy
group `SSet.KanPi` of the singular simplicial set, naturally in the pointed space `(X, x)`.

The proof removes one coordinate of the cube at a time, by the path fibration.
-/
