/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.CategoryTheory.IsConnected
import Mathlib.CategoryTheory.ConnectedComponents
import Mathlib.CategoryTheory.Filtered.Basic
import Mathlib.CategoryTheory.Limits.Preserves.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Kernels
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory

/-!
# Inheritance of the boundary datum by adjacent aeons (CCC-2)

`C` is the category of configurations, `D` any category with zero morphisms, and the brane tower is
a family of functors `A₀ ⟶ A₁, A₂` from `C` to `D`. A configuration is *observable* if `A₀` is not
zero there, and an *aeon* is a connected component of the full subcategory of observable
configurations. An *approach* of an aeon `𝒜` to `Y` is a filtered diagram inside `𝒜` with colimit
`Y`, where `A₀ Y = 0`. (Sections `Γ(Y, Aₖ)` are contravariant in the bundle `Y`, so for bundles `C`
is the opposite category: the diagram is cofiltered in bundles and `Y` is its limit.) The *boundary
datum* of `𝒜` along the approach, in degree `k`, is the colimit of `Aₖ/A₀` along the diagram: it is
computed inside `𝒜` alone.

* `Approach.isColimit_quotient`: if `Aₖ` is continuous along the approach, that is, preserves
  its colimit, then the boundary datum is `(Aₖ/A₀)(Y)`. Continuity of `A₀` is not needed.
* `inheritance`: so for two approaches to the same `Y`, of the same aeon or of two adjacent ones,
  there is exactly one isomorphism of the boundary data over `(Aₖ/A₀)(Y)`.
* `quotient_iso`: and `(Aₖ/A₀)(Y)` is `Aₖ Y`.

Without continuity the two data are unrelated: `QOU.InformationTheory.AeonInheritanceSharp`.

## References

- [penrose2010] R. Penrose, "Cycles of Time", Bodley Head 2010.
- [leitner2026] information-theory/aeon-boundary-inheritance
-/

set_option autoImplicit false

namespace QOU.AeonInheritance

open CategoryTheory CategoryTheory.Limits

universe w w' v u v' u'

variable {C : Type u} [Category.{v} C] {D : Type u'} [Category.{v'} D] [HasZeroMorphisms D]

/-- A configuration is observable if the degree-0 algebra is not zero there. -/
def observable (A₀ : C ⥤ D) : ObjectProperty C := fun X => ¬IsZero (A₀.obj X)

/-- **Aeons**: the connected components of the observable subcategory. -/
abbrev Aeon (A₀ : C ⥤ D) := ConnectedComponents (observable A₀).FullSubcategory

/-- The quotient `Aₖ/A₀` of the brane tower: a functor with a projection from `Aₖ` that is a
cokernel of the inclusion at every configuration. -/
structure JetQuotient {A₀ A : C ⥤ D} (i : A₀ ⟶ A) where
  /-- the quotient -/
  Q : C ⥤ D
  /-- the projection -/
  p : A ⟶ Q
  /-- degree-0 sections have class zero -/
  zero : ∀ X, i.app X ≫ p.app X = 0
  /-- the universal property at every configuration -/
  isCokernel : ∀ X, IsColimit (CokernelCofork.ofπ (p.app X) (zero X))

/-- **An approach** of the aeon `𝒜` to `Y`: a filtered diagram in `𝒜` with colimit `Y`, where the
degree-0 algebra vanishes. -/
structure Approach (A₀ : C ⥤ D) (𝒜 : Aeon A₀) (Y : C) where
  /-- the index category -/
  J : Type w
  [cat : Category.{w'} J]
  [filtered : IsFiltered J]
  /-- the diagram of observable configurations -/
  diag : J ⥤ (observable A₀).FullSubcategory
  /-- the diagram lies in the aeon -/
  mem : ∀ j, Quotient.mk _ (diag.obj j) = 𝒜
  /-- the maps to the boundary object -/
  ι : diag ⋙ (observable A₀).ι ⟶ (Functor.const J).obj Y
  /-- the boundary object is the limit configuration of the diagram -/
  isColimit : IsColimit (Cocone.mk Y ι)
  /-- the degree-0 algebra vanishes at the boundary -/
  horizon : IsZero (A₀.obj Y)

attribute [instance] Approach.cat Approach.filtered

variable {A₀ A : C ⥤ D} {i : A₀ ⟶ A} {𝒜 ℬ : Aeon A₀} {Y : C}

/-- The aeon boundary `∂𝒜`: the objects at which `𝒜` has an approach. -/
def boundary (𝒜 : Aeon A₀) : Set C := {Y | Nonempty (Approach.{w, w'} A₀ 𝒜 Y)}

/-- Two aeons are adjacent if their boundaries share an object. -/
def Adjacent (𝒜 ℬ : Aeon A₀) : Prop := (boundary.{w, w'} 𝒜 ∩ boundary.{w, w'} ℬ).Nonempty

namespace Approach

/-- The configurations of the approach. -/
abbrev F (L : Approach.{w, w'} A₀ 𝒜 Y) : L.J ⥤ C := L.diag ⋙ (observable A₀).ι

/-- The approach as a cocone. -/
abbrev cocone (L : Approach.{w, w'} A₀ 𝒜 Y) : Cocone L.F := Cocone.mk Y L.ι

/-- `A` **preserves** the approach, or is continuous along it: its value at the boundary object
is the colimit of its values inside the aeon. -/
abbrev Preserves (L : Approach.{w, w'} A₀ 𝒜 Y) (A : C ⥤ D) : Prop := PreservesColimit L.F A

/-- **The boundary datum is the value at the boundary object.** -/
noncomputable def isColimit_quotient (L : Approach.{w, w'} A₀ 𝒜 Y) (q : JetQuotient i)
    [L.Preserves A] : IsColimit (q.Q.mapCocone L.cocone) := by
  have hA := isColimitOfPreserves A L.isColimit
  have epi : ∀ X, Epi (q.p.app X) := fun X =>
    ⟨fun _ _ h => Cofork.IsColimit.hom_ext (q.isCokernel X) h⟩
  let pre : ∀ s : Cocone (L.F ⋙ q.Q), Cocone (L.F ⋙ A) := fun s =>
    (Cocones.precompose (Functor.whiskerLeft L.F q.p)).obj s
  have kill : ∀ (s : Cocone (L.F ⋙ q.Q)), i.app Y ≫ hA.desc (pre s) = 0 := fun s =>
    L.horizon.eq_of_src _ _
  refine
    { desc := fun s => (q.isCokernel Y).desc (CokernelCofork.ofπ (hA.desc (pre s)) (kill s))
      fac := fun s j => ?_
      uniq := fun s m hm => ?_ }
  · have := epi (L.F.obj j)
    rw [← cancel_epi (q.p.app (L.F.obj j))]
    have h1 : q.p.app Y ≫ (q.isCokernel Y).desc (CokernelCofork.ofπ (hA.desc (pre s)) (kill s)) =
        hA.desc (pre s) := (q.isCokernel Y).fac _ WalkingParallelPair.one
    have h2 : A.map (L.ι.app j) ≫ hA.desc (pre s) = q.p.app (L.F.obj j) ≫ s.ι.app j :=
      hA.fac (pre s) j
    generalize (q.isCokernel Y).desc (CokernelCofork.ofπ (hA.desc (pre s)) (kill s)) = g at h1 ⊢
    calc q.p.app (L.F.obj j) ≫ q.Q.map (L.ι.app j) ≫ g
        = A.map (L.ι.app j) ≫ q.p.app Y ≫ g := by
          rw [← Category.assoc, ← Category.assoc]
          exact congrArg (· ≫ g) (q.p.naturality (L.ι.app j)).symm
      _ = _ := by rw [h1, h2]
  · have := epi Y
    have h1 : q.p.app Y ≫ (q.isCokernel Y).desc (CokernelCofork.ofπ (hA.desc (pre s)) (kill s)) =
        hA.desc (pre s) := (q.isCokernel Y).fac _ WalkingParallelPair.one
    rw [← cancel_epi (q.p.app Y), h1]
    refine hA.uniq (pre s) _ fun j => ?_
    calc A.map (L.ι.app j) ≫ q.p.app Y ≫ m
        = q.p.app (L.F.obj j) ≫ q.Q.map (L.ι.app j) ≫ m := by
          rw [← Category.assoc, ← Category.assoc]
          exact congrArg (· ≫ m) (q.p.naturality (L.ι.app j))
      _ = _ := congrArg (q.p.app (L.F.obj j) ≫ ·) (hm j)

end Approach

/-- **At the boundary the quotient is the algebra itself**, because the degree-0 part is zero. -/
theorem quotient_iso (q : JetQuotient i) (hY : IsZero (A₀.obj Y)) : IsIso (q.p.app Y) := by
  let c := CokernelCofork.ofπ (f := i.app Y) (𝟙 (A.obj Y)) (hY.eq_of_src _ _)
  have h1 : q.p.app Y ≫ (q.isCokernel Y).desc c = 𝟙 _ :=
    (q.isCokernel Y).fac c WalkingParallelPair.one
  refine ⟨(q.isCokernel Y).desc c, h1, Cofork.IsColimit.hom_ext (q.isCokernel Y) ?_⟩
  calc q.p.app Y ≫ (q.isCokernel Y).desc c ≫ q.p.app Y
      = 𝟙 _ ≫ q.p.app Y := by rw [← Category.assoc, h1]
    _ = q.p.app Y ≫ 𝟙 _ := by simp

/-- **Inheritance, CCC-2.** Let `Y` be a common boundary object of two aeons, and let `t` and
`t'` be their boundary data in degree `k`, each computed along an approach inside its own aeon. If
`Aₖ` is continuous along both approaches, there is exactly one isomorphism `t ≅ t'` over the value
at `Y`. -/
theorem inheritance (L : Approach.{w, w'} A₀ 𝒜 Y) (L' : Approach.{w, w'} A₀ ℬ Y)
    (q : JetQuotient i) [L.Preserves A] [L'.Preserves A]
    {t : Cocone (L.F ⋙ q.Q)} (ht : IsColimit t) {t' : Cocone (L'.F ⋙ q.Q)} (ht' : IsColimit t') :
    ∃! e : t.pt ≅ t'.pt,
      e.hom ≫ ht'.desc (q.Q.mapCocone L'.cocone) = ht.desc (q.Q.mapCocone L.cocone) := by
  let a := ht.coconePointUniqueUpToIso (L.isColimit_quotient q)
  let b := ht'.coconePointUniqueUpToIso (L'.isColimit_quotient q)
  have ha : a.hom = ht.desc (q.Q.mapCocone L.cocone) := rfl
  have hb : b.hom = ht'.desc (q.Q.mapCocone L'.cocone) := rfl
  refine ⟨a ≪≫ b.symm, ?_, fun e he => ?_⟩
  · simp [← ha, ← hb]
  · ext1
    rw [← hb, ← ha] at he
    simp [← he]

end QOU.AeonInheritance
