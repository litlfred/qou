import MathlibExt.HomotopyGroupFunctor
import QOU.Transcendental.MathlibExt.PathFibration
import QOU.Transcendental.MathlibExt.SingularLoops

/-!
# SingularPi: `kanMap`

* `kanMap`: the map of simplicial homotopy groups of a based map.
* `sphereMap`: the image of a sphere.
* `kanMap_mk`
* `kanMap_comp`
* `kanMap_congr`
* `kanMap_id`
* `kanIso`: the isomorphism of an isomorphism of spaces.
* `kanIso_apply`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

/-- The map of simplicial homotopy groups of a based map. -/
noncomputable def kanMap (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (n : ℕ) :
    KanPi (singVertex x) n →* KanPi (singVertex y) n :=
  h ▸ KanPi.map (toSSet.map f) (singVertex x) n

/-- The image of a sphere. -/
noncomputable def sphereMap (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (a : Sphere (singVertex x) n) :
    Sphere (singVertex y) n :=
  ⟨(toSSet.map f).app _ a.1, fun i => by
    subst h; exact (Sphere.map (toSSet.map f) a).2 i⟩

theorem kanMap_mk (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (a : Sphere (singVertex x) n) :
    kanMap f h n (KanPi.mk a) = KanPi.mk (sphereMap f h a) := by
  subst h; rfl

theorem kanMap_comp (f : X ⟶ Y) (g : Y ⟶ Z) {x : X} {y : Y} {z : Z} (h : f x = y) (h' : g y = z)
    (h'' : (f ≫ g) x = z) (a : KanPi (singVertex x) n) :
    kanMap g h' n (kanMap f h n a) = kanMap (f ≫ g) h'' n a := by
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  rw [kanMap_mk, kanMap_mk, kanMap_mk]; rfl

theorem kanMap_congr {f g : X ⟶ Y} (e : f = g) {x : X} {y : Y} (h : f x = y) (h' : g x = y)
    (a : KanPi (singVertex x) n) : kanMap f h n a = kanMap g h' n a := by
  subst e; rfl

theorem kanMap_id {x : X} (h : (𝟙 X : X ⟶ X) x = x) (a : KanPi (singVertex x) n) :
    kanMap (𝟙 X) h n a = a := by
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  rw [kanMap_mk]; rfl

/-- The isomorphism of an isomorphism of spaces. -/
noncomputable def kanIso (e : X ≅ Y) {x : X} {y : Y} (h : e.hom x = y) (n : ℕ) :
    KanPi (singVertex x) n ≃* KanPi (singVertex y) n :=
  have h' : e.inv y = x := by rw [← h]; exact ConcreteCategory.congr_hom e.hom_inv_id x
  { kanMap e.hom h n with
    invFun := kanMap e.inv h' n
    left_inv := fun a => (kanMap_comp _ _ _ _ (by rw [e.hom_inv_id]; rfl) a).trans
      ((kanMap_congr e.hom_inv_id _ rfl a).trans (kanMap_id _ a))
    right_inv := fun a => (kanMap_comp _ _ _ _ (by rw [e.inv_hom_id]; rfl) a).trans
      ((kanMap_congr e.inv_hom_id _ rfl a).trans (kanMap_id _ a)) }

theorem kanIso_apply (e : X ≅ Y) {x : X} {y : Y} (h : e.hom x = y) (a : KanPi (singVertex x) n) :
    kanIso e h n a = kanMap e.hom h n a := rfl

end TopCat
