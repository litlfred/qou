import QOU.MathlibExt.SingularPi.KanMapMk

/-!
# SingularPi: `loopMap_const`

* `loopMap`: the map of loop spaces of a based map.
* `loopMap_const`

Archimedean step: T3 `loopMap_const`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

/-! ### Loops -/

/-- The map of loop spaces of a based map. -/
def loopMap (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) : loopSpace X x ⟶ loopSpace Y y :=
  ofHom ⟨fun γ => (γ.map f.hom.continuous).cast h.symm h.symm,
    continuous_induced_rng.mpr ((ContinuousMap.continuous_postcomp f.hom).comp continuous_induced_dom)⟩

theorem loopMap_const (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) :
    loopMap f h constLoop = constLoop := Path.ext (funext fun _ => h)

end TopCat
