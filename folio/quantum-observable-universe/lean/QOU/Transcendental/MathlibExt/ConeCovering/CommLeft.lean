import QOU.Transcendental.MathlibExt.ConeCovering.IsCoveringMapProj2

/-!
# ConeCovering: `comm_left`

* `coneCover.left`: the copies of `BA`, mapped to the covering of `BP`.
* `coneCover.right`: the copies of `BA`, mapped to the cone points.
* `coneCover`: the covering of the mapping cone of `BA ⟶ BP`.
* `comm_left`

Archimedean step: T3 `comm_left`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- The copies of `BA`, mapped to the covering of `BP`. -/
noncomputable abbrev coneCover.left :
    toTop.obj (copies Q (nerve (SingleObj A))) ⟶ toTop.obj (nerveCover π) :=
  toTop.map (nerveCover.lift a h)

/-- The copies of `BA`, mapped to the cone points. -/
noncomputable abbrev coneCover.right (Q A : Type u) [Group A] :
    toTop.obj (copies Q (nerve (SingleObj A))) ⟶ toTop.obj (copies Q Δ[0]) :=
  toTop.map (copies.map Q (toPoint _))

/-- The covering of the mapping cone of `BA ⟶ BP`. -/
noncomputable def coneCover : TopCat.{u} :=
  doubleCylinder (coneCover.left a h) (coneCover.right Q A)

namespace coneCover

theorem comm_left : toTop.map (copies.proj Q (nerve (SingleObj A))) ≫ classifyingSpace.map a =
    left a h ≫ toTop.map (nerveCover.proj π) := by
  rw [← Functor.map_comp, nerveCover.lift_proj, Functor.map_comp]; rfl

end coneCover

end TopCat
