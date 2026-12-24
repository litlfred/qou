import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# Stage `T0`: in a braided monoidal category, gradings stabilise the braiding

No rings, no modules.  Let `C` be a braided monoidal category.  A **grading** is a natural
endomorphism `g` of the identity functor that is multiplicative on tensor products,
`g (X ⊗ Y) = g X ⊗ g Y`.  Proved:

* `Grading.comm`: any two gradings commute (naturality of one applied to a component of the other);
* `braid_fixed`: `β_{X,Y} ≫ g_{Y⊗X} = g_{X⊗Y} ≫ β_{X,Y}` — the braiding is fixed by every grading;
* `mono_fixed`: the monodromy `β_{X,Y} ≫ β_{Y,X}` is fixed by every grading.

So the grading torus (the `R`-points of the diagonalizable group scheme, see
`T2DiagonalizableGrading`) acts on the braid data by conjugation trivially: it stabilises the
braiding, and changing a twist by a grading cannot change the double braiding.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0BraidFixedByGrading

open CategoryTheory MonoidalCategory BraidedCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- A grading: a natural, multiplicative endomorphism of the identity. -/
structure Grading (C : Type u) [Category.{v} C] [MonoidalCategory C] where
  app : ∀ X : C, X ⟶ X
  natural : ∀ {X Y : C} (f : X ⟶ Y), f ≫ app Y = app X ≫ f
  tensor : ∀ X Y : C, app (X ⊗ Y) = app X ⊗ₘ app Y

theorem Grading.comm (g h : Grading C) (X : C) : g.app X ≫ h.app X = h.app X ≫ g.app X :=
  h.natural (g.app X)

variable [BraidedCategory C]

/-- The braiding is fixed by every grading. -/
theorem braid_fixed (g : Grading C) (X Y : C) :
    (β_ X Y).hom ≫ g.app (Y ⊗ X) = g.app (X ⊗ Y) ≫ (β_ X Y).hom := by
  rw [g.tensor, g.tensor]
  exact (BraidedCategory.braiding_naturality (g.app X) (g.app Y)).symm

/-- The monodromy `β_{X,Y} ≫ β_{Y,X}` is fixed by every grading. -/
theorem mono_fixed (g : Grading C) (X Y : C) :
    ((β_ X Y).hom ≫ (β_ Y X).hom) ≫ g.app (X ⊗ Y) = g.app (X ⊗ Y) ≫ ((β_ X Y).hom ≫ (β_ Y X).hom) := by
  rw [Category.assoc, braid_fixed g Y X, ← Category.assoc, braid_fixed g X Y, Category.assoc]

end QOU.PreTranscription.T0BraidFixedByGrading
