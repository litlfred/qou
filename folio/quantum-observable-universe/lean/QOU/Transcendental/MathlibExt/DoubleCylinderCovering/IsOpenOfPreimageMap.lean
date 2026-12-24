import QOU.Transcendental.MathlibExt.DoubleCylinderCovering.MapEqIff

/-!
# DoubleCylinderCovering: `isOpen_of_preimage_map`

* `isOpen_of_preimage_map`: a set is open if its preimage under the map of double mapping
  cylinders is open.

Archimedean step: T3 `isOpen_of_preimage_map`
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

variable {G : Type v} [Group G] (ρX : G →* End X) (ρY : G →* End Y) (ρV : G →* End V)
  (hf : ∀ s, ρX s ≫ f = f ≫ ρY s) (hg : ∀ s, ρX s ≫ g = g ≫ ρV s)

variable {ρX ρY ρV} {a : X ⟶ X'} {b : Y ⟶ Y'} {c : V ⟶ V'} (h : a ≫ f' = f ≫ b)
  (h' : a ≫ g' = g ≫ c)

/-- A set is open if its preimage under the map of double mapping cylinders is open. -/
theorem isOpen_of_preimage_map (sa : Function.Surjective a) (qa : IsOpenMap a) (qb : IsQuotientMap b)
    (qc : IsQuotientMap c) {U : Set (doubleCylinder f' g')} (hU : IsOpen (map a b c h h' ⁻¹' U)) :
    IsOpen U := by
  rw [isOpen_iff] at hU ⊢
  obtain ⟨h₁, h₂, h₃⟩ := hU
  refine ⟨?_, ?_, ?_⟩
  · have q : IsQuotientMap (Prod.map a id : X × I → X' × I) :=
      (qa.prodMap IsOpenMap.id).isQuotientMap (a.hom.continuous.prodMap continuous_id)
        (sa.prodMap Function.surjective_id)
    refine q.isOpen_preimage.mp ?_
    convert h₁ using 1
    ext ⟨x, t⟩
    exact iff_of_eq (congrArg (· ∈ U) (map_cyl_apply a b c h h' x t).symm)
  · refine qb.isOpen_preimage.mp ?_
    convert h₂ using 1
    ext y
    exact iff_of_eq (congrArg (· ∈ U) (map_incl_apply a b c h h' y).symm)
  · refine qc.isOpen_preimage.mp ?_
    convert h₃ using 1
    ext v
    exact iff_of_eq (congrArg (· ∈ U) (map_inr_apply a b c h h' v).symm)

end TopCat.doubleCylinder
