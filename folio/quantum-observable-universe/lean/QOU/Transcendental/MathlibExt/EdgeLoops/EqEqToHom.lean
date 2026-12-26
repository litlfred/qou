import QOU.Transcendental.MathlibExt.EdgeLoops.MapClassAlongMap

/-!
# EdgeLoops: `eq_eqToHom`

* `eq_eqToHom`

Archimedean step: T3 `eq_eqToHom`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

theorem eq_eqToHom {C : Type*} [Category C] {A B B' A' : C} {f : B ⟶ B'} {h : A = B} {h' : B' = A'}
    {e : A = A'} (he : eqToHom h ≫ f ≫ eqToHom h' = eqToHom e) :
    f = eqToHom (h.symm.trans (e.trans h'.symm)) := by
  subst h h'; simpa using he

end SSet
