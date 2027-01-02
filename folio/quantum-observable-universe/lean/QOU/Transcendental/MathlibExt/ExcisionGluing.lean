import QOU.MathlibExt.ExcisionGluing.ConeAcyclicOfCover

/-!
# Gluing isomorphisms on singular homology

* `TopCat.coneAcyclic_of_cover`: let `Y` be the union of the interiors of `V₁` and `V₂`. If a map
  `f : X ⟶ Y` is an isomorphism on homology over `V₁`, over `V₂` and over `V₁ ∩ V₂`, then `f` is one.
* `TopCat.isIso_homologyMap_of_cover`: the same for the maps on homology.
* `TopCat.relIso_excision`: excision for two sets whose interiors cover the space.

Archimedean step: T3 `relIso_excision`
-/

open CategoryTheory Opposite Simplicial Limits ChainComplex

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

section

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

/-- **Excision.** If the interiors of `V₁` and `V₂` cover `Y`, the pair `(V₂, V₁ ∩ V₂)` has the
relative homology of `(Y, V₁)`. -/
theorem relIso_excision (V₁ V₂ : Set Y) (hc : interior V₁ ∪ interior V₂ = Set.univ) :
    RelIso ((chains k).map (subMap (Set.inter_subset_right : V₁ ∩ V₂ ⊆ V₂)))
      ((chains k).map (subι V₁)) ((chains k).map (subMap (Set.inter_subset_left : V₁ ∩ V₂ ⊆ V₁)))
      ((chains k).map (subι V₂)) (by rw [← Functor.map_comp, ← Functor.map_comp]; rfl) := by
  have cov : ∀ y, ∃ V ∈ ({V₁, V₂} : Set (Set Y)), y ∈ interior V := fun y => by
    rcases hc.symm ▸ Set.mem_univ y with h | h
    · exact ⟨V₁, Or.inl rfl, h⟩
    · exact ⟨V₂, Or.inr rfl, h⟩
  have h₁ : V₁ ∈ ({V₁, V₂} : Set (Set Y)) := Or.inl rfl
  have h₂ : V₂ ∈ ({V₁, V₂} : Set (Set Y)) := Or.inr rfl
  have inj {W : Set Y} (hW : W ∈ ({V₁, V₂} : Set (Set Y))) (n : ℕ) :
      Function.Injective ((toSmall hW).app (op ⦋n⦌)) := fun a b h =>
    toSing_injective (f := subι W) Subtype.val_injective (congrArg Subtype.val h)
  have step := SSet.relIso_of_bijective (k := k)
    (toSSet.map (subMap (Set.inter_subset_right : V₁ ∩ V₂ ⊆ V₂))) (toSmall h₁)
    (toSSet.map (subMap (Set.inter_subset_left : V₁ ∩ V₂ ⊆ V₁))) (toSmall h₂) rfl
    (fun n => toSing_injective (Set.inclusion_injective Set.inter_subset_right)) (inj h₁) (by
      rintro n ⟨⟨f⟩, W, hW, h⟩
      change simplex n ⟶ Y at f
      obtain ⟨g, hg⟩ := exists_lift f fun t => h ⟨t.down, rfl⟩
      rcases hW with rfl | rfl
      · exact Or.inl ⟨toSing g, Subtype.ext (congrArg toSing hg)⟩
      · exact Or.inr ⟨toSing g, Subtype.ext (congrArg toSing hg)⟩)
    (fun n x x' h => Or.inl (inj h₂ n h)) (by
      rintro n ⟨a⟩ ⟨b⟩ h
      change simplex n ⟶ of V₂ at a
      change simplex n ⟶ of V₁ at b
      have h' (t) : (a t : Y) = b t :=
        ConcreteCategory.congr_hom (congrArg ULift.down (congrArg Subtype.val h)) t
      exact ⟨toSing (ofHom ⟨fun t => ⟨a t, h' t ▸ (b t).2, (a t).2⟩,
        (continuous_subtype_val.comp a.hom.continuous).subtype_mk _⟩), rfl⟩)
  have q : QuasiIso (smallι k ({V₁, V₂} : Set (Set Y))) := by
    rw [quasiIso_iff_coneAcyclic, coneAcyclic_iff]
    exact isIso_homologyMap_small _ cov
  have m₁ := SSet.mono_chains_map (k := k) (toSmall h₁) (inj h₁)
  have m₂ := mono_chains (k := k) (subι V₁) Subtype.val_injective
  have step' := RelIso.of_quasiIso (i := (SSet.chains k).map (toSmall h₁))
    (j := (chains k).map (subι V₁)) (p := 𝟙 _) (q := smallι k {V₁, V₂})
    ((((SSet.chains k).map_comp _ _).symm.trans rfl).trans (Category.id_comp _).symm)
    (quasiIso_of_isIso (𝟙 _)) q
  have c := step.comp step'
  have e : (SSet.chains k).map (toSmall h₂) ≫ smallι k {V₁, V₂} = (chains k).map (subι V₂) :=
    ((SSet.chains k).map_comp _ _).symm
  simp only [e, Category.comp_id] at c
  exact c

end

end TopCat
