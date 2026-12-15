import Mathlib.CategoryTheory.Category.Basic

/-!
# Observability does not see the aether section

A section `q` of the aether line bundle changes only the differential layer `d_q`; the
category `C`, its objects and its morphisms are the base datum. `Layered C q` is `C`
equipped with the label of a section, carrying the category structure of `C` unchanged.

* `hom_eq` — the morphism types of `Layered C q₁` and `Layered C q₂` are the same type.
* `observable_iff` — `Hom(𝟙, Ad A)` is trivial over one section iff over every other.

This is the whole content of `prop:observability-q-independent`: it is a statement about
what a section is allowed to change, and it holds because the section does not enter the
morphism spaces.
-/

set_option autoImplicit false

namespace QOU.ObservabilitySection

open CategoryTheory

universe v u w

/-- `C` with the label of an aether section `q`; only the differential layer would use `q`. -/
@[nolint unusedArguments]
def Layered (C : Type u) {Q : Type w} (_q : Q) : Type u := C

variable {C : Type u} [Category.{v} C] {Q : Type w}

instance (q : Q) : Category.{v} (Layered C q) := inferInstanceAs (Category.{v} C)

/-- An object of `C`, read over the section `q`. -/
def at_ (q : Q) (X : C) : Layered C q := X

/-- **The morphism spaces do not depend on the section.** -/
theorem hom_eq (q₁ q₂ : Q) (X Y : C) : (at_ q₁ X ⟶ at_ q₁ Y) = (at_ q₂ X ⟶ at_ q₂ Y) := rfl

/-- **Observability is a property of the base.** `Hom(𝟙, Ad A)` is a subsingleton (zero)
over one section exactly when it is over another. -/
theorem observable_iff (q₁ q₂ : Q) (one ad : C) :
    Subsingleton (at_ q₁ one ⟶ at_ q₁ ad) ↔ Subsingleton (at_ q₂ one ⟶ at_ q₂ ad) :=
  Iff.rfl

end QOU.ObservabilitySection
