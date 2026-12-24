import QOU.Transcendental.MathlibExt.RealizationAttach.PreHomotopyMem

/-!
# RealizationAttach: `continuous_preHomotopy`

* `continuous_preHomotopy`

Archimedean step: T3 `continuous_preHomotopy`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem continuous_preHomotopy :
    Continuous fun p : I × (total f y ⁻¹' punctured y) => preHomotopy p.1 p.2 := by
  let W := total f y ⁻¹' punctured y
  have op {A : Type u} [TopologicalSpace A] (g : A → W)
      (hg : IsOpenMap fun a => (g a : toTop.obj F ⊕ simplex.{u} m)) : IsOpenMap g := by
    intro U hU
    have e : g '' U = Subtype.val ⁻¹' ((fun a => (g a : toTop.obj F ⊕ simplex.{u} m)) '' U) := by
      ext w
      exact ⟨fun ⟨a, ha, e⟩ => ⟨a, ha, congrArg _ e⟩, fun ⟨a, ha, e⟩ => ⟨a, ha, Subtype.ext e⟩⟩
    rw [e]
    exact (hg U hU).preimage continuous_subtype_val
  let g₁ : toTop.obj F → W := fun a => ⟨Sum.inl a, h.map_mem_punctured a⟩
  let g₂ : {t : simplex.{u} m // t ≠ bary m} → W := fun t => ⟨Sum.inr t.1, fun e =>
    t.2 (h.eq_of_interior interior_bary e.symm).symm⟩
  have o₁ : IsOpenMap g₁ := op g₁ isOpenMap_inl
  have o₂ : IsOpenMap g₂ := op g₂ (isOpenMap_inr.comp (isOpen_ne.isOpenMap_subtype_val))
  have c₁ : Continuous g₁ := continuous_inl.subtype_mk _
  have c₂ : Continuous g₂ := (continuous_inr.comp continuous_subtype_val).subtype_mk _
  let e : (I × toTop.obj F) ⊕ (I × {t : simplex.{u} m // t ≠ bary m}) → I × W :=
    Sum.elim (Prod.map id g₁) (Prod.map id g₂)
  have q : IsQuotientMap e := by
    refine IsOpenMap.isQuotientMap ?_ ?_ ?_
    · exact isOpenMap_sum.mpr ⟨IsOpenMap.id.prodMap o₁, IsOpenMap.id.prodMap o₂⟩
    · exact (continuous_id.prodMap c₁).sumElim (continuous_id.prodMap c₂)
    · rintro ⟨s, ⟨a | t, hz⟩⟩
      · exact ⟨Sum.inl (s, a), rfl⟩
      · exact ⟨Sum.inr (s, ⟨t, fun e => hz (congrArg (pointOf y) e)⟩), rfl⟩
  rw [q.continuous_iff, continuous_sum_dom]
  exact ⟨(toTop.map f).hom.continuous.comp continuous_snd,
    (charMap y).hom.continuous.comp continuous_radial⟩

end IsAttach

end SSet
