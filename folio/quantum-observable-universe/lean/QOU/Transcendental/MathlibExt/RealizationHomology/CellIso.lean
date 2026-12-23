import QOU.MathlibExt.RealizationHomology.MapPointOf

/-!
# RealizationHomology: `cellIso`

* `cellIso`: the open cells are homeomorphic.
* `_root_.TopCat.mapSub`: a continuous map, restricted to subsets of the source and the target.
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

open TopCat

variable {k : Type u} [Ring k] {F' K' F K : SSet.{u}} {m : ℕ}

namespace IsAttach

variable {f' : F' ⟶ K'} {y' : K' _⦋m⦌} {f : F ⟶ K} {y : K _⦋m⦌} (h' : IsAttach f' y')
  (h : IsAttach f y) (p : F' ⟶ F) (q : K' ⟶ K) (w : f' ≫ q = p ≫ f) (hq : q.app _ y' = y)

/-- The open cells are homeomorphic. -/
noncomputable def cellIso : of (openCell f') ≅ of (openCell f) := by
  let g : openCell f' → openCell f := fun x => ⟨toTop.map q x, mapsTo_openCell h' h q hq x x.2⟩
  have cg : Continuous g :=
    ((toTop.map q).hom.continuous.comp continuous_subtype_val).subtype_mk _
  refine TopCat.isoOfHomeo (Equiv.toHomeomorphOfContinuousOpen (Equiv.ofBijective g ⟨?_, ?_⟩) cg ?_)
  · rintro ⟨x, hx⟩ ⟨x', hx'⟩ e
    obtain ⟨t, ht, rfl⟩ := h'.exists_interior hx
    obtain ⟨t', ht', rfl⟩ := h'.exists_interior hx'
    have e : toTop.map q (pointOf y' t) = toTop.map q (pointOf y' t') := congrArg Subtype.val e
    rw [map_pointOf q hq, map_pointOf q hq] at e
    exact Subtype.ext (congrArg (pointOf y') (h.eq_of_interior ht e))
  · rintro ⟨x, hx⟩
    obtain ⟨t, ht, rfl⟩ := h.exists_interior hx
    exact ⟨⟨pointOf y' t, fun e => (h'.mem_range_iff t).mp e ht⟩, Subtype.ext (map_pointOf q hq t)⟩
  · intro W hW
    have hW' : IsOpen (Subtype.val '' W) := h'.isOpen_openCell.isOpenMap_subtype_val W hW
    have : g '' W = Subtype.val ⁻¹' (toTop.map q '' (Subtype.val '' W)) := by
      ext z
      constructor
      · rintro ⟨x, hx, rfl⟩; exact ⟨x, ⟨x, hx, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨x, hx, rfl⟩, e⟩; exact ⟨x, hx, Subtype.ext e⟩
    change IsOpen (g '' W)
    rw [this]
    refine IsOpen.preimage continuous_subtype_val ?_
    rw [← h.isQuotientMap_total.isOpen_preimage, isOpen_sum_iff]
    constructor
    · convert isOpen_empty
      refine Set.eq_empty_of_forall_notMem fun a => ?_
      rintro ⟨_, ⟨x, hx, rfl⟩, e⟩
      exact mapsTo_openCell h' h q hq x x.2 ⟨a, e.symm⟩
    · convert hW'.preimage (charMap y').hom.continuous using 1
      ext t
      constructor
      · rintro ⟨_, ⟨⟨x, hx'⟩, hx, rfl⟩, e⟩
        obtain ⟨t', ht', rfl⟩ := h'.exists_interior hx'
        have e : toTop.map q (pointOf y' t') = pointOf y t := e
        rw [map_pointOf q hq] at e
        obtain rfl := h.eq_of_interior ht' e
        exact ⟨_, hx, rfl⟩
      · exact fun ht => ⟨_, ht, map_pointOf q hq t⟩

/-- A continuous map, restricted to subsets of the source and the target. -/
def _root_.TopCat.mapSub {X Y : TopCat.{u}} (f : X ⟶ Y) {U : Set X} {V : Set Y}
    (h : Set.MapsTo f U V) : of U ⟶ of V :=
  ofHom ⟨h.restrict, (f.hom.continuous.comp continuous_subtype_val).subtype_mk _⟩

end IsAttach

end SSet
