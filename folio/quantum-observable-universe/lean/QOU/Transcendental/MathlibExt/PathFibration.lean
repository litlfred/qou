import QOU.Transcendental.MathlibExt.PathFibration.ExistsLoopIsoMk

/-!
# The path fibration

Let `Y` be a space with a base point `y`, and `P` the space of the paths that start at `y`.

* `TopCat.hornLifting_endpoint`: on singular simplicial sets, the end point `P ⟶ Y` is a Kan fibration.
* `TopCat.loopIso`: `KanPi` of `Y` in degree `n + 1` is `KanPi` of the loop space in degree `n`, as
  groups and naturally in `Y`.

Archimedean step: T3 `loopIso_naturality`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

variable {Y y}

variable {Z : TopCat.{u}} (f : Y ⟶ Z)

/-! ### Naturality -/

variable (y) in
/-- The map of path spaces. -/
def pathSpaceMap : pathSpace Y y ⟶ pathSpace Z (f y) :=
  ofHom ⟨fun γ => ⟨f.hom.comp γ.1, congrArg f γ.2⟩,
    Continuous.subtype_mk ((ContinuousMap.continuous_postcomp f.hom).comp continuous_subtype_val) _⟩

variable (y) in
/-- The map of loop spaces. -/
def loopSpaceMap : loopSpace Y y ⟶ loopSpace Z (f y) :=
  ofHom ⟨fun γ => γ.map f.hom.continuous,
    continuous_induced_rng.mpr ((ContinuousMap.continuous_postcomp f.hom).comp continuous_induced_dom)⟩

theorem loopIso_naturality (n : ℕ) (a : KanPi (singVertex y) (n + 1)) :
    loopIso Z (f y) n (KanPi.map (toSSet.map f) (singVertex y) (n + 1) a) =
      KanPi.map (toSSet.map (loopSpaceMap y f)) (singVertex constLoop) n (loopIso Y y n a) := by
  obtain ⟨s, rfl⟩ := KanPi.mk_surjective a
  obtain ⟨l, z, hz, h, h'⟩ := exists_loopIso_mk s
  rw [loopIso_mk z hz h h']
  refine loopIso_mk (l := Sphere.map (toSSet.map (loopSpaceMap y f)) l)
    ((toSSet.map (pathSpaceMap y f)).app _ z) ?_ (fun i hi => ?_) ?_
  · exact congrArg ((toSSet.map f).app _) hz
  · rw [← app_face, h i hi]; rfl
  · rw [← app_face, h']; rfl

end TopCat
