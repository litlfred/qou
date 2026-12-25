import QOU.MathlibExt.DoubleCylinderCovering.IsQuotientMapMap

/-!
# Coverings of double mapping cylinders

Let a group `G` act on `X`, `Y` and `V`, let `f : X ⟶ Y` and `g : X ⟶ V` be equivariant, and let
`a : X ⟶ X'`, `b : Y ⟶ Y'` and `c : V ⟶ V'` be quotients by these actions.

* `TopCat.doubleCylinder.deck`: the action of `G` on the double mapping cylinder of `f` and `g`.
* `TopCat.doubleCylinder.map_eq_iff`, `TopCat.doubleCylinder.isQuotientMap_map`: the double mapping
  cylinder of the quotients is the quotient of the double mapping cylinder.
-/
