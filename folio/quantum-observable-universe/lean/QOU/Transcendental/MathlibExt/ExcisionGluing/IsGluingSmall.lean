import QOU.MathlibExt.ExcisionGluing.ToSingInjective

/-!
# ExcisionGluing: `isGluing_small`

* `isGluing_small`

Archimedean step: T3 `isGluing_small`
-/

open CategoryTheory Opposite Simplicial Limits ChainComplex

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}}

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

end TopCat
