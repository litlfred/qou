import QOU.Transcendental.MathlibExt.SingularPi.LoopIsoNatural

/-!
# SingularPi: `cubeMap_const`

* `cubeSpace`: the space of cubes with constant boundary.
* `constCube`: the constant cube.
* `cubeMap`: the map of spaces of cubes of a based map.
* `cubeMap_const`

Archimedean step: T3 `cubeMap_const`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

/-! ### Cubes -/

/-- The space of cubes with constant boundary. -/
abbrev cubeSpace (N : Type) (X : TopCat.{u}) (x : X) : TopCat.{u} := of (GenLoop N X x)

/-- The constant cube. -/
abbrev constCube {N : Type} {X : TopCat.{u}} {x : X} : cubeSpace N X x := GenLoop.const

/-- The map of spaces of cubes of a based map. -/
def cubeMap (N : Type) (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) :
    cubeSpace N X x ⟶ cubeSpace N Y y :=
  ofHom ⟨HomotopyGroupFunctor.genLoopMap f.hom h, Continuous.subtype_mk
    ((ContinuousMap.continuous_postcomp f.hom).comp continuous_subtype_val) _⟩

theorem cubeMap_const {N : Type} (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) :
    cubeMap N f h constCube = constCube := GenLoop.ext _ _ fun _ => h

end TopCat
