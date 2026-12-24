import QOU.Transcendental.MathlibExt.EdgeLoops.EqEqToHom

/-!
# EdgeLoops: `eq_conj`

* `eq_conj`

Archimedean step: T3 `eq_conj`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

theorem eq_conj {C : Type*} [Category C] {A B B' A' : C} {f : B ⟶ B'} {g : A ⟶ A'} {h : A = B}
    {h' : B' = A'} (he : eqToHom h ≫ f ≫ eqToHom h' = g) :
    f = eqToHom h.symm ≫ g ≫ eqToHom h'.symm := by
  subst h h'; simpa using he

end SSet
