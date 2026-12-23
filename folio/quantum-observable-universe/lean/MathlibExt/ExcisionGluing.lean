import MathlibExt.SmallChains
import MathlibExt.ConeAcyclic

/-!
# Gluing isomorphisms on singular homology

* `SSet.isGluing_chains`: the chains of the union of two subcomplexes.
* `TopCat.coneAcyclic_of_cover`: let `Y` be the union of the interiors of `V₁` and `V₂`. If a map
  `f : X ⟶ Y` is an isomorphism on homology over `V₁`, over `V₂` and over `V₁ ∩ V₂`, then `f` is one.
* `TopCat.isIso_homologyMap_of_cover`: the same for the maps on homology.
-/

open CategoryTheory Opposite Simplicial ChainComplex

universe u

namespace SSet

variable {k : Type u} [Ring k] {K₀ K₁ K₂ K : SSet.{u}}

theorem chains_map_injective {K L : SSet.{u}} (f : K ⟶ L) (n : ℕ)
    (h : Function.Injective (f.app (op ⦋n⦌))) : Function.Injective (((chains k).map f).f n) :=
  Finsupp.mapDomain_injective h

/-- The chains of a simplicial set that is the union of two parts. -/
theorem isGluing_chains (p₁ : K₀ ⟶ K₁) (p₂ : K₀ ⟶ K₂) (i₁ : K₁ ⟶ K) (i₂ : K₂ ⟶ K)
    (comm : p₁ ≫ i₁ = p₂ ≫ i₂) (h₁ : ∀ n, Function.Injective (i₁.app (op ⦋n⦌)))
    (h₂ : ∀ n, Function.Injective (i₂.app (op ⦋n⦌)))
    (h₀ : ∀ n, Function.Injective (p₁.app (op ⦋n⦌)))
    (cover : ∀ n (x : K _⦋n⦌), (∃ a, i₁.app _ a = x) ∨ ∃ b, i₂.app _ b = x)
    (inter : ∀ n (a : K₁ _⦋n⦌) (b : K₂ _⦋n⦌), i₁.app _ a = i₂.app _ b →
      ∃ x, p₁.app _ x = a ∧ p₂.app _ x = b) :
    IsGluing ((chains k).map p₁) ((chains k).map p₂) ((chains k).map i₁) ((chains k).map i₂) where
  comm n x := by
    have := ConcreteCategory.congr_hom
      (congrArg (fun f => ((chains k).map f).f n) comm) x
    simp only [Functor.map_comp, HomologicalComplex.comp_f] at this
    exact this
  inj₁ n := chains_map_injective _ n (h₁ n)
  inj₂ n := chains_map_injective _ n (h₂ n)
  inj n := chains_map_injective _ n (h₀ n)
  split n z := by
    let S : Submodule k (((chains k).obj K).X n) :=
      LinearMap.range (((chains k).map i₁).f n).hom ⊔ LinearMap.range (((chains k).map i₂).f n).hom
    have : z ∈ S := mem_of_single S (fun x => by
      rcases cover n x with ⟨a, rfl⟩ | ⟨b, rfl⟩
      · exact Submodule.mem_sup_left ⟨single a, chains_map_single _ _⟩
      · exact Submodule.mem_sup_right ⟨single b, chains_map_single _ _⟩) z
    obtain ⟨_, ⟨a, rfl⟩, _, ⟨b, rfl⟩, h⟩ := Submodule.mem_sup.mp this
    exact ⟨a, b, h.symm⟩
  inter n a b h := by
    classical
    change (K₁ _⦋n⦌) →₀ k at a
    change (K₂ _⦋n⦌) →₀ k at b
    replace h : Finsupp.mapDomain (i₁.app _) a = Finsupp.mapDomain (i₂.app _) b := h
    have supp (x : K₁ _⦋n⦌) (hx : a x ≠ 0) : x ∈ Set.range (p₁.app (op ⦋n⦌)) := by
      have e := Finsupp.mapDomain_apply (h₁ n) a x
      rw [h] at e
      have : i₁.app _ x ∈ (Finsupp.mapDomain (i₂.app _) b).support := by
        rw [Finsupp.mem_support_iff, e]; exact hx
      obtain ⟨y, _, hy⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support this)
      obtain ⟨z, hz, _⟩ := inter n x y hy.symm
      exact ⟨z, hz⟩
    refine ⟨Finsupp.comapDomain (p₁.app _) a (h₀ n).injOn, ?_, ?_⟩
    · exact Finsupp.mapDomain_comapDomain _ (h₀ n) a fun x hx => supp x (by simpa using hx)
    · refine Finsupp.mapDomain_injective (h₂ n) ?_
      refine Eq.trans ?_ h
      change Finsupp.mapDomain _ (Finsupp.mapDomain _ _) = _
      have c : i₂.app (op ⦋n⦌) ∘ p₂.app _ = i₁.app _ ∘ p₁.app _ :=
        (congrArg (fun f => NatTrans.app f (op ⦋n⦌)) comm).symm
      rw [← Finsupp.mapDomain_comp, c, Finsupp.mapDomain_comp]
      exact congrArg _ (Finsupp.mapDomain_comapDomain _ (h₀ n) a
        fun x hx => supp x (by simpa using hx))

end SSet

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

/-- The inclusion of a subset. -/
abbrev subι (U : Set X) : of U ⟶ X := ofHom ⟨Subtype.val, continuous_subtype_val⟩

/-- The inclusion of a subset in another. -/
abbrev subMap {U V : Set X} (h : U ⊆ V) : of U ⟶ of V :=
  ofHom ⟨Set.inclusion h, continuous_inclusion h⟩

/-- The restriction of a map to the preimage of a subset. -/
abbrev restrict (f : X ⟶ Y) (V : Set Y) : of (f ⁻¹' V) ⟶ of V :=
  ofHom ⟨V.restrictPreimage f, f.hom.continuous.restrictPreimage⟩

/-- The singular set of a member of a family, in the small simplices. -/
noncomputable def toSmall {𝒰 : Set (Set X)} {U : Set X} (hU : U ∈ 𝒰) : toSSet.obj (of U) ⟶ (small 𝒰).toSSet where
  app m s := ⟨(toSSet.map (subι U)).app m s, U, hU, by
    rintro _ ⟨p, rfl⟩; exact (toSSetObjEquiv (of U) m s p).2⟩
  naturality m m' θ := by
    funext s
    exact Subtype.ext (congrFun ((toSSet.map (subι U)).naturality θ) s)

theorem toSing_injective {n : ℕ} {f : X ⟶ Y} (hf : Function.Injective f) :
    Function.Injective ((toSSet.map f).app (op ⦋n⦌)) := by
  rintro ⟨a⟩ ⟨b⟩ h
  refine ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext fun p => hf ?_))
  exact ConcreteCategory.congr_hom (congrArg ULift.down h) p

theorem isGluing_small (U V : Set X) :
    IsGluing ((chains k).map (subMap (Set.inter_subset_left : U ∩ V ⊆ U)))
      ((chains k).map (subMap (Set.inter_subset_right : U ∩ V ⊆ V)))
      ((SSet.chains k).map (toSmall (Set.mem_insert U {V})))
      ((SSet.chains k).map (toSmall (Set.mem_insert_of_mem U (Set.mem_singleton V)))) := by
  have inj {W : Set X} (hW : W ∈ ({U, V} : Set (Set X))) (n : ℕ) :
      Function.Injective ((toSmall hW).app (op ⦋n⦌)) := fun a b h =>
    toSing_injective (f := subι W) Subtype.val_injective (congrArg Subtype.val h)
  refine SSet.isGluing_chains (toSSet.map _) (toSSet.map _) _ _ ?_ (inj _) (inj _)
    (fun n => toSing_injective (Set.inclusion_injective Set.inter_subset_left)) ?_ ?_
  · ext m s
    rfl
  · rintro n ⟨⟨f⟩, W, hW, h⟩
    change simplex n ⟶ X at f
    obtain ⟨g, hg⟩ := exists_lift f fun t => h ⟨t.down, rfl⟩
    rcases hW with rfl | rfl
    · exact Or.inl ⟨toSing g, Subtype.ext (congrArg toSing hg)⟩
    · exact Or.inr ⟨toSing g, Subtype.ext (congrArg toSing hg)⟩
  · rintro n ⟨a⟩ ⟨b⟩ h
    change simplex n ⟶ of U at a
    change simplex n ⟶ of V at b
    have h' (t) : (a t : X) = b t :=
      ConcreteCategory.congr_hom (congrArg ULift.down (congrArg Subtype.val h)) t
    refine ⟨toSing (ofHom ⟨fun t => ⟨a t, (a t).2, h' t ▸ (b t).2⟩,
      (continuous_subtype_val.comp a.hom.continuous).subtype_mk _⟩), rfl, ?_⟩
    exact ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext fun t => Subtype.ext (h' t)))

/-- The map of small simplices of a map of spaces. -/
noncomputable def smallMap (f : X ⟶ Y) (V₁ V₂ : Set Y) :
    (small {f ⁻¹' V₁, f ⁻¹' V₂}).toSSet ⟶ (small {V₁, V₂}).toSSet where
  app m s := ⟨(toSSet.map f).app m s.1, by
    obtain ⟨s, W, hW, h⟩ := s
    rcases hW with rfl | rfl
    · exact ⟨V₁, Or.inl rfl, by rintro _ ⟨p, rfl⟩; exact h ⟨p, rfl⟩⟩
    · exact ⟨V₂, Or.inr rfl, by rintro _ ⟨p, rfl⟩; exact h ⟨p, rfl⟩⟩⟩
  naturality m m' θ := by
    funext s
    exact Subtype.ext (congrFun ((toSSet.map f).naturality θ) s.1)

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
    · rw [← Functor.map_comp, ← Functor.map_comp]; rfl
    · rw [← Functor.map_comp, ← Functor.map_comp]; rfl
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

end TopCat
