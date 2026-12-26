import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.IsClosedIff

/-!
# DoubleCylinderHomology: `toEnds`

* `toEnds`: the end of the cylinder that a point belongs to.
* `toEnds_cyl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-! ### The points of the double mapping cylinder -/

/-- The end of the cylinder that a point belongs to. -/
noncomputable def toEnds : doubleCylinder f g → Option (Y ⊕ V) :=
  descFun f g (fun z => if z.2 = 0 then some (Sum.inl (f z.1)) else
    if z.2 = 1 then some (Sum.inr (g z.1)) else none) (fun y => some (Sum.inl y))
    (fun v => some (Sum.inr v)) (by simp) (by simp)

theorem toEnds_cyl (z : X × I) : toEnds f g (cyl f g z) = if z.2 = 0 then some (Sum.inl (f z.1)) else
    if z.2 = 1 then some (Sum.inr (g z.1)) else none := descFun_cyl f g ..

end TopCat.doubleCylinder
