import QOU.Transcendental.MathlibExt.ExcisionGluing.IsGluingSmall

set_option backward.isDefEq.respectTransparency false

/-!
# ExcisionGluing: `smallMap`

* `smallMap`: the map of small simplices of a map of spaces.
* `coneAcyclic_of_cover`: **Gluing over a cover.** If `f` is an isomorphism on homology over two
  sets whose interiors cover `Y`, and over their intersection, then it is an isomorphism on
  homology.
* `isIso_homologyMap_of_cover`: gluing over a cover, for the maps on homology.
* `mono_chains`
-/

open CategoryTheory Opposite Simplicial Limits ChainComplex

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

/-- The map of small simplices of a map of spaces. -/
noncomputable def smallMap (f : X ⟶ Y) (V₁ V₂ : Set Y) :
    (small {f ⁻¹' V₁, f ⁻¹' V₂}).toSSet ⟶ (small {V₁, V₂}).toSSet where
  app m := TypeCat.ofHom fun s => ⟨(toSSet.map f).app m s.1, by
    obtain ⟨s, W, hW, h⟩ := s
    rcases hW with rfl | rfl
    · exact ⟨V₁, Or.inl rfl, by rintro _ ⟨p, rfl⟩; exact h ⟨p, rfl⟩⟩
    · exact ⟨V₂, Or.inr rfl, by rintro _ ⟨p, rfl⟩; exact h ⟨p, rfl⟩⟩⟩
  naturality m m' θ := by
    refine ConcreteCategory.hom_ext _ _ fun s => ?_
    apply Subtype.ext
    exact ConcreteCategory.congr_hom ((toSSet.map f).naturality θ) s.1

/-- **Gluing over a cover.** If `f` is an isomorphism on homology over two sets whose interiors cover
`Y`, and over their intersection, then it is an isomorphism on homology. -/
theorem coneAcyclic_of_cover (f : X ⟶ Y) (V₁ V₂ : Set Y) (hc : interior V₁ ∪ interior V₂ = Set.univ)
    (h₁ : ConeAcyclic ((chains k).map (restrict f V₁)))
    (h₂ : ConeAcyclic ((chains k).map (restrict f V₂)))
    (h₀ : ConeAcyclic ((chains k).map (restrict f (V₁ ∩ V₂)))) :
    ConeAcyclic ((chains k).map f) := by
  have cov : ∀ y, ∃ V ∈ ({V₁, V₂} : Set (Set Y)), y ∈ interior V := fun y => by
    rcases hc.symm ▸ Set.mem_univ y with h | h
    · exact ⟨V₁, Or.inl rfl, h⟩
    · exact ⟨V₂, Or.inr rfl, h⟩
  have cov' : ∀ x, ∃ U ∈ ({f ⁻¹' V₁, f ⁻¹' V₂} : Set (Set X)), x ∈ interior U := fun x => by
    obtain ⟨V, hV, h⟩ := cov (f x)
    refine ⟨f ⁻¹' V, ?_, preimage_interior_subset_interior_preimage f.hom.continuous h⟩
    rcases hV with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
  have key : ConeAcyclic ((SSet.chains k).map (smallMap f V₁ V₂)) := by
    refine ConeAcyclic.glue (isGluing_small (f ⁻¹' V₁) (f ⁻¹' V₂)) (isGluing_small V₁ V₂)
      (φ₀ := (chains k).map (restrict f (V₁ ∩ V₂))) (φ₁ := (chains k).map (restrict f V₁))
      (φ₂ := (chains k).map (restrict f V₂)) ?_ ?_ ?_ ?_ h₀ h₁ h₂
    · exact ((chains k).map_comp _ _).symm.trans
        ((chains k).map_comp (restrict f (V₁ ∩ V₂)) (subMap Set.inter_subset_left))
    · exact ((chains k).map_comp _ _).symm.trans
        ((chains k).map_comp (restrict f (V₁ ∩ V₂)) (subMap Set.inter_subset_right))
    · refine ((SSet.chains k).map_comp _ _).symm.trans (Eq.trans ?_ ((SSet.chains k).map_comp _ _))
      rfl
    · refine ((SSet.chains k).map_comp _ _).symm.trans (Eq.trans ?_ ((SSet.chains k).map_comp _ _))
      rfl
  rw [coneAcyclic_iff] at key ⊢
  intro n
  have := key n
  have := isIso_homologyMap_small (k := k) _ cov n
  have := isIso_homologyMap_small (k := k) _ cov' n
  have e : smallι k _ ≫ (chains k).map f = (SSet.chains k).map (smallMap f V₁ V₂) ≫ smallι k _ :=
    ((SSet.chains k).map_comp _ _).symm.trans ((SSet.chains k).map_comp (smallMap f V₁ V₂) (small _).ι)
  have e' := congrArg (fun a => HomologicalComplex.homologyMap a n) e
  simp only [HomologicalComplex.homologyMap_comp] at e'
  have : IsIso (HomologicalComplex.homologyMap (smallι k {f ⁻¹' V₁, f ⁻¹' V₂}) n ≫
      HomologicalComplex.homologyMap ((chains k).map f) n) := e' ▸ inferInstance
  exact IsIso.of_isIso_comp_left
    (HomologicalComplex.homologyMap (smallι k {f ⁻¹' V₁, f ⁻¹' V₂}) n) _

/-- Gluing over a cover, for the maps on homology. -/
theorem isIso_homologyMap_of_cover (f : X ⟶ Y) (V₁ V₂ : Set Y)
    (hc : interior V₁ ∪ interior V₂ = Set.univ)
    (h₁ : ∀ n, IsIso (HomologicalComplex.homologyMap ((chains k).map (restrict f V₁)) n))
    (h₂ : ∀ n, IsIso (HomologicalComplex.homologyMap ((chains k).map (restrict f V₂)) n))
    (h₀ : ∀ n, IsIso (HomologicalComplex.homologyMap ((chains k).map (restrict f (V₁ ∩ V₂))) n))
    (n : ℕ) : IsIso (HomologicalComplex.homologyMap ((chains k).map f) n) :=
  (coneAcyclic_iff _).mp (coneAcyclic_of_cover f V₁ V₂ hc ((coneAcyclic_iff _).mpr h₁)
    ((coneAcyclic_iff _).mpr h₂) ((coneAcyclic_iff _).mpr h₀)) n

section

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

theorem mono_chains (f : X ⟶ Y) (hf : Function.Injective f) : Mono ((chains k).map f) :=
  SSet.mono_chains_map (k := k) (toSSet.map f) fun _ => toSing_injective hf

end

end TopCat
