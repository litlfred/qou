import QOU.Transcendental.MathlibExt.DoubleCylinderCovering.IsOpenOfPreimageMap

/-!
# DoubleCylinderCovering: `isQuotientMap_map`

* `isQuotientMap_map`: the map of double mapping cylinders of quotient maps is a quotient map.
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

variable {G : Type v} [Group G] (ρX : G →* End X) (ρY : G →* End Y) (ρV : G →* End V)
  (hf : ∀ s, ρX s ≫ f = f ≫ ρY s) (hg : ∀ s, ρX s ≫ g = g ≫ ρV s)

variable {ρX ρY ρV} {a : X ⟶ X'} {b : Y ⟶ Y'} {c : V ⟶ V'} (h : a ≫ f' = f ≫ b)
  (h' : a ≫ g' = g ≫ c)

/-- The map of double mapping cylinders of quotient maps is a quotient map. -/
theorem isQuotientMap_map (sa : Function.Surjective a) (qa : IsOpenMap a) (qb : IsQuotientMap b)
    (qc : IsQuotientMap c) : IsQuotientMap (map a b c h h') := by
  refine isQuotientMap_iff.mpr ⟨fun p => ?_, fun U =>
    ⟨fun hU => hU.preimage (map a b c h h').hom.continuous,
      isOpen_of_preimage_map h h' sa qa qb qc⟩⟩
  rcases exists_point f' g' p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · obtain ⟨x, rfl⟩ := sa x; exact ⟨_, map_cyl_apply ..⟩
  · obtain ⟨y, rfl⟩ := qb.surjective y; exact ⟨_, map_incl_apply ..⟩
  · obtain ⟨v, rfl⟩ := qc.surjective v; exact ⟨_, map_inr_apply ..⟩

end TopCat.doubleCylinder
