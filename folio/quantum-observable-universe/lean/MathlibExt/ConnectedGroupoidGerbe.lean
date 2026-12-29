/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Conj
import Mathlib.CategoryTheory.Core
import Mathlib.CategoryTheory.SingleObj
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.CategoryTheory.Monoidal.NaturalTransformation

/-!
# Transitions of charts and the gerbe of objects isomorphic to a given one

Let `𝒳` be a category, `t` a reference object with `G = Aut t`, and `x i` a family of objects with
reference isomorphisms `θ i : t ≅ x i`. Changes of chart `α i j : x i ≅ x j` are written in `G` as
`transition θ α i j = θ i ≫ α i j ≫ (θ j)⁻¹`. For fibre functors, `𝒳` is a full subcategory of the
monoidal functors with monoidal natural transformations and `G = Aut^⊗(τ)`.

* `transition_cocycle_iff`: `g i k = g j k * g i j` holds **exactly** when `α i j ≫ α j k = α i k`.
  Associativity of composition gives the equivalence, not the cocycle condition itself.
* `exists_transition_not_cocycle`: when `G` is nontrivial there are transitions that fail it.
* `transition_change_ref`: other reference isomorphisms change `g` by a coboundary.
* `cocycle_eq_coboundary`: a cocycle indexed by all pairs of charts is a coboundary.
* `exists_conjAut_eq`: `Aut x ≅ G` by conjugation, up to an inner automorphism of `G`.
* `gerbeFunctor_isEquivalence`: if every object is isomorphic to `t`, the groupoid of isomorphisms of `𝒳` is
  equivalent to the one-object groupoid of `G`, that is, `𝒳` is a `G`-gerbe over a point.
-/

universe u v u₁ v₁ u₂ v₂

namespace MathlibExt.ConnectedGroupoidGerbe

open CategoryTheory

variable {𝒳 : Type u} [Category.{v} 𝒳] {t : 𝒳} {I : Type*} {x : I → 𝒳}

/-- The change of chart `α i j`, written in `Aut t` through the reference isomorphisms. -/
def transition (θ : ∀ i, t ≅ x i) (α : ∀ i j, x i ≅ x j) (i j : I) : Aut t :=
  Aut.of (θ i ≪≫ α i j ≪≫ (θ j).symm)

/-- **The cocycle condition for the transitions is the compatibility of the changes of chart.** -/
theorem transition_cocycle_iff (θ : ∀ i, t ≅ x i) (α : ∀ i j, x i ≅ x j) (i j k : I) :
    transition θ α i k = transition θ α j k * transition θ α i j ↔ α i j ≪≫ α j k = α i k := by
  have h : transition θ α j k * transition θ α i j =
      Aut.of (θ i ≪≫ (α i j ≪≫ α j k) ≪≫ (θ k).symm) := by
    ext1; ext
    simp [transition, Aut.mul_asIso]
  rw [h]
  constructor
  · intro e
    have e' := congrArg (fun f : Aut t => (θ i).symm ≪≫ f.asIso ≪≫ θ k) e
    ext
    simpa [transition] using (congrArg Iso.hom e').symm
  · intro e
    rw [e]
    rfl

/-- **The cocycle condition is not automatic**: if `Aut t` is nontrivial, already the constant
family of charts `t` has changes of chart whose transitions violate it. -/
theorem exists_transition_not_cocycle [Nontrivial (Aut t)] (i : I) :
    ∃ α : ∀ _ _ : I, t ≅ t,
      transition (fun _ : I => Iso.refl t) α i i ≠
        transition (fun _ : I => Iso.refl t) α i i * transition (fun _ : I => Iso.refl t) α i i := by
  obtain ⟨g, hg⟩ := exists_ne (1 : Aut t)
  refine ⟨fun _ _ => g.asIso, fun h => hg ?_⟩
  have h' : g.asIso ≪≫ g.asIso = g.asIso := (transition_cocycle_iff _ (fun _ _ => g.asIso) i i i).mp h
  exact mul_eq_left.mp (Aut.ext h' : g * g = g)

/-- Changing the reference isomorphisms changes the transitions by a coboundary. -/
theorem transition_change_ref (θ θ' : ∀ i, t ≅ x i) (α : ∀ i j, x i ≅ x j) (i j : I) :
    transition θ' α i j =
      Aut.of (θ j ≪≫ (θ' j).symm) * transition θ α i j *
        (Aut.of (θ i ≪≫ (θ' i).symm))⁻¹ := by
  ext1; ext
  simp [transition, Aut.mul_asIso, Aut.inv_asIso]

/-- A cocycle indexed by all pairs of charts is a coboundary. -/
theorem cocycle_eq_coboundary {G : Type*} [Group G] (g : I → I → G)
    (hg : ∀ i j k, g i k = g j k * g i j) (o i j : I) : g i j = g o j * (g o i)⁻¹ := by
  rw [hg o i j, mul_inv_cancel_right]

/-- Compatible changes of chart always exist: pass through the reference object. -/
theorem compatible_through_ref (θ : ∀ i, t ≅ x i) (i j k : I) :
    ((θ i).symm ≪≫ θ j) ≪≫ ((θ j).symm ≪≫ θ k) = (θ i).symm ≪≫ θ k := by
  ext
  simp

/-- **`Aut x ≅ Aut t` by conjugation, up to an inner automorphism.** -/
theorem exists_conjAut_eq {y : 𝒳} (a b : t ≅ y) :
    ∃ h : Aut t, ∀ g : Aut t, b.conjAut g = a.conjAut (h * g * h⁻¹) := by
  refine ⟨Aut.of (a ≪≫ b.symm).symm, fun g => ?_⟩
  ext1; ext
  simp [Iso.conjAut_apply, Aut.mul_asIso, Aut.inv_asIso]

/-- The functor from the one-object groupoid of `Aut t` to the groupoid of isomorphisms of `𝒳`. -/
def gerbeFunctor (t : 𝒳) : SingleObj (Aut t) ⥤ Core 𝒳 where
  obj _ := ⟨t⟩
  map g := ⟨(g : Aut t).asIso⟩
  map_id _ := rfl
  map_comp _ _ := rfl

instance (t : 𝒳) : (gerbeFunctor t).Faithful where
  map_injective h := Aut.ext (congrArg CoreHom.iso h)

instance (t : 𝒳) : (gerbeFunctor t).Full where
  map_surjective f := ⟨Aut.of f.iso, rfl⟩

/-- **A category in which every object is isomorphic to `t` is an `Aut t`-gerbe over a point**: its
groupoid of isomorphisms is equivalent to the one-object groupoid of `Aut t`. -/
theorem gerbeFunctor_isEquivalence (t : 𝒳) (h : ∀ y : 𝒳, Nonempty (t ≅ y)) :
    (gerbeFunctor t).IsEquivalence where
  essSurj := ⟨fun y => ⟨SingleObj.star _, (h y.of).map fun e => Groupoid.isoEquivHom _ _ |>.symm ⟨e⟩⟩⟩

/-- Conversely, the equivalence forces all objects to be isomorphic to `t`. -/
theorem nonempty_iso_of_isEquivalence (t : 𝒳) [(gerbeFunctor t).IsEquivalence] (y : 𝒳) :
    Nonempty (t ≅ y) :=
  ⟨((gerbeFunctor t).objObjPreimageIso ⟨y⟩).hom.iso⟩

/-- **Fibre functors.** Let `P` single out the fibre functors among the monoidal functors `C ⥤ D`,
with monoidal natural transformations as maps, and let `τ` be one of them. The fibre functors form
an `Aut^⊗(τ)`-gerbe exactly when any fibre functor is isomorphic to `τ`. -/
theorem fibreFunctors_gerbe_iff {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D]
    (P : ObjectProperty (LaxMonoidalFunctor C D)) (τ : P.FullSubcategory) :
    (gerbeFunctor τ).IsEquivalence ↔ ∀ τ' : P.FullSubcategory, Nonempty (τ ≅ τ') :=
  ⟨fun _ => nonempty_iso_of_isEquivalence τ, gerbeFunctor_isEquivalence τ⟩

/-- **Transitions of fibre functors and the gerbe they form**, every item of `prop:fibre-functor-gerbe`. Let `P` single out
the fibre functors among the monoidal functors `C ⥤ D`, with monoidal natural transformations as maps, and `τ` one of them.
(1) A monoidal isomorphism `η : τ ≅ τ'` gives `Aut τ ≃* Aut τ'` by conjugation, and another `η'` changes it by an inner
automorphism. (2) The cocycle condition for the transitions is the compatibility of the changes of chart; if it holds the
cocycle is a coboundary; and it fails for some changes of chart when `Aut τ` is not trivial. (3) The inclusion of the
one-object groupoid of `Aut τ` is an equivalence exactly when every fibre functor is isomorphic to `τ`. -/
theorem fibre_functor_gerbe {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D]
    (P : ObjectProperty (LaxMonoidalFunctor C D)) (τ : P.FullSubcategory) :
    (∀ (τ' : P.FullSubcategory) (η : τ ≅ τ'), ∃ φ : Aut τ ≃* Aut τ', (∀ g : Aut τ, (φ g).asIso = η.symm ≪≫ g.asIso ≪≫ η) ∧
      ∀ η' : τ ≅ τ', ∃ h : Aut τ, ∀ g : Aut τ, η'.symm ≪≫ g.asIso ≪≫ η' = (φ (h * g * h⁻¹)).asIso) ∧
    (∀ (I : Type u) (x : I → P.FullSubcategory) (θ : ∀ i, τ ≅ x i) (α : ∀ i j, x i ≅ x j),
      (∀ i j k, transition θ α i k = transition θ α j k * transition θ α i j ↔ α i j ≪≫ α j k = α i k) ∧
      ((∀ i j k, transition θ α i k = transition θ α j k * transition θ α i j) →
        ∀ o i j, transition θ α i j = transition θ α o j * (transition θ α o i)⁻¹)) ∧
    (∀ (I : Type u), Nonempty I → Nontrivial (Aut τ) →
      ∃ (x : I → P.FullSubcategory) (θ : ∀ i, τ ≅ x i) (α : ∀ i j, x i ≅ x j) (i j k : I),
        transition θ α i k ≠ transition θ α j k * transition θ α i j) ∧
    ((gerbeFunctor τ).IsEquivalence ↔ ∀ τ' : P.FullSubcategory, Nonempty (τ ≅ τ')) := by
  refine ⟨fun τ' η => ⟨η.conjAut, fun g => ?_, fun η' => ?_⟩, fun I x θ α => ⟨transition_cocycle_iff θ α,
    fun h o i j => cocycle_eq_coboundary _ h o i j⟩, fun I ⟨i⟩ _ => ?_, fibreFunctors_gerbe_iff P τ⟩
  · ext; simp [Iso.conjAut_apply]
  · obtain ⟨h, hh⟩ := exists_conjAut_eq η η'
    exact ⟨h, fun g => by rw [← hh g]; ext; simp [Iso.conjAut_apply]⟩
  · obtain ⟨α, hα⟩ := exists_transition_not_cocycle (t := τ) i
    exact ⟨fun _ => τ, fun _ => Iso.refl τ, α, i, i, i, hα⟩

end MathlibExt.ConnectedGroupoidGerbe
