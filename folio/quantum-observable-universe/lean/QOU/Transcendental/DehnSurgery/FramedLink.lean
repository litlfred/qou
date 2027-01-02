import Mathlib.Analysis.Complex.Circle
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Separation.Hausdorff

/-!
# Integral Dehn surgery on a framed link

A *framed link* in a space `M` is a finite family of disjoint solid tori `Circle × Disc`, embedded so that the interiors of
the tubes are open. `M'` is an *integral surgery* on `M` if the complements of the open tubes of two framed links are
homeomorphic in such a way that the boundary point `(z, w)` of a tube in `M` goes to the boundary point `(w, z)` of the tube
in `M'`. So the circle that bounds a disc in the new solid torus is the longitude of the old one, and every longitude can
occur, because the framing of the link is free.

The relation is symmetric (`SurgeryMap.exists_symm`). The main tool of the file is the gluing lemma `SurgeryMap.glue`: surgeries on two
closed pieces of a space that agree on the common part give a surgery on the space.

Archimedean step: T3 `SurgeryMap.glue`
-/

set_option autoImplicit false

namespace QOU.Core.DehnSurgery

open Set

/-- The closed unit disc. -/
abbrev Disc := Metric.closedBall (0 : ℂ) 1

theorem Disc.norm_le (w : Disc) : ‖(w : ℂ)‖ ≤ 1 := mem_closedBall_zero_iff.1 w.2

/-- The boundary circle of the disc. -/
def rim (z : Circle) : Disc := ⟨z, mem_closedBall_zero_iff.2 (Circle.norm_coe z).le⟩

@[simp] theorem coe_rim (z : Circle) : ((rim z : Disc) : ℂ) = z := rfl

/-- A framed link: disjoint solid tori with open interiors. -/
structure FramedLink (ι M : Type*) [TopologicalSpace ι] [TopologicalSpace M] where
  /-- The solid tori. -/
  toFun : ι × Circle × Disc → M
  cont : Continuous toFun
  inj : Function.Injective toFun
  isOpen_tube : IsOpen (toFun '' {x | ‖(x.2.2 : ℂ)‖ < 1})

namespace FramedLink

variable {ι M : Type*} [TopologicalSpace ι] [TopologicalSpace M]

/-- The union of the open tubes. -/
def tube (L : FramedLink ι M) : Set M := L.toFun '' {x | ‖(x.2.2 : ℂ)‖ < 1}

/-- The exterior of the link: the complement of the open tubes. -/
def ext (L : FramedLink ι M) : Set M := L.tubeᶜ

theorem isClosed_ext (L : FramedLink ι M) : IsClosed L.ext := L.isOpen_tube.isClosed_compl

theorem mem_ext_iff (L : FramedLink ι M) (x : ι × Circle × Disc) : L.toFun x ∈ L.ext ↔ ‖(x.2.2 : ℂ)‖ = 1 := by
  have h := Disc.norm_le x.2.2
  constructor
  · intro hx
    by_contra hne
    exact hx ⟨x, lt_of_le_of_ne h hne, rfl⟩
  · rintro hx ⟨y, hy, hyx⟩
    rw [L.inj hyx] at hy
    exact absurd hx (ne_of_lt hy)

theorem rim_mem_ext (L : FramedLink ι M) (i : ι) (z w : Circle) : L.toFun (i, z, rim w) ∈ L.ext :=
  (L.mem_ext_iff _).2 (Circle.norm_coe w)

end FramedLink

variable {ι κ M M' N₁ N₂ N₁' N₂' : Type*} [TopologicalSpace ι] [TopologicalSpace κ] [TopologicalSpace M]
  [TopologicalSpace M'] [TopologicalSpace N₁] [TopologicalSpace N₂] [TopologicalSpace N₁'] [TopologicalSpace N₂']

/-- **A surgery map**: a continuous bijection between the exteriors that exchanges the two circles on every torus. In a
compact Hausdorff space it is a homeomorphism (`SurgeryMap.homeomorph`). -/
structure SurgeryMap (L : FramedLink ι M) (L' : FramedLink ι M') (f : M → M') : Prop where
  contOn : ContinuousOn f L.ext
  bij : BijOn f L.ext L'.ext
  swap : ∀ i z w, f (L.toFun (i, z, rim w)) = L'.toFun (i, w, rim z)

/-- `M'` is an integral surgery on a link in `M` with components indexed by `ι`. -/
def IsSurgery (ι M M' : Type*) [TopologicalSpace ι] [TopologicalSpace M] [TopologicalSpace M'] : Prop :=
  ∃ (L : FramedLink ι M) (L' : FramedLink ι M') (f : M → M'), SurgeryMap L L' f

/-- In compact Hausdorff spaces a surgery map is a homeomorphism of the exteriors. -/
noncomputable def SurgeryMap.homeomorph [CompactSpace M] [T2Space M'] {L : FramedLink ι M} {L' : FramedLink ι M'}
    {f : M → M'} (h : SurgeryMap L L' f) : L.ext ≃ₜ L'.ext :=
  have : CompactSpace L.ext := isCompact_iff_compactSpace.1 L.isClosed_ext.isCompact
  Continuous.homeoOfEquivCompactToT2 (f := h.bij.equiv f) (h.contOn.mapsToRestrict h.bij.mapsTo)

theorem SurgeryMap.homeomorph_apply [CompactSpace M] [T2Space M'] {L : FramedLink ι M} {L' : FramedLink ι M'}
    {f : M → M'} (h : SurgeryMap L L' f) (x : L.ext) : (h.homeomorph x : M') = f x := rfl

/-- The inverse of a surgery map is a surgery map. -/
theorem SurgeryMap.exists_symm [CompactSpace M] [T2Space M'] [Nonempty M] {L : FramedLink ι M} {L' : FramedLink ι M'}
    {f : M → M'} (h : SurgeryMap L L' f) : ∃ g : M' → M, SurgeryMap L' L g ∧ ∀ x ∈ L.ext, g (f x) = x := by
  have h1 : ∀ x ∈ L.ext, Function.invFunOn f L.ext (f x) = x := fun x hx => h.bij.injOn.leftInvOn_invFunOn hx
  have h2 : ∀ y : L'.ext, Function.invFunOn f L.ext y = h.homeomorph.symm y := fun y => by
    obtain ⟨x, rfl⟩ := h.homeomorph.surjective y
    rw [Homeomorph.symm_apply_apply, h.homeomorph_apply, h1 _ x.2]
  refine ⟨Function.invFunOn f L.ext, ⟨?_, ?_, fun i z w => ?_⟩, h1⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    exact (continuous_subtype_val.comp h.homeomorph.symm.continuous).congr fun y => (h2 y).symm
  · exact Set.InvOn.bijOn ⟨fun y hy => h.bij.surjOn.rightInvOn_invFunOn hy, fun x hx => h1 x hx⟩
      h.bij.surjOn.mapsTo_invFunOn h.bij.mapsTo
  · rw [← h.swap, h1 _ (L.rim_mem_ext _ _ _)]

/-- The union of two links in two closed pieces of a space. -/
theorem FramedLink.exists_sum (L₁ : FramedLink ι N₁) (L₂ : FramedLink κ N₂) {p₁ : N₁ → M} {p₂ : N₂ → M}
    (c₁ : Topology.IsClosedEmbedding p₁) (c₂ : Topology.IsClosedEmbedding p₂)
    (cov : ∀ x, (∃ a, p₁ a = x) ∨ ∃ b, p₂ b = x)
    (d₁ : ∀ x b, p₁ (L₁.toFun x) ≠ p₂ b) (d₂ : ∀ x a, p₂ (L₂.toFun x) ≠ p₁ a) :
    ∃ L : FramedLink (ι ⊕ κ) M, (∀ i x, L.toFun (Sum.inl i, x) = p₁ (L₁.toFun (i, x))) ∧
      (∀ i x, L.toFun (Sum.inr i, x) = p₂ (L₂.toFun (i, x))) ∧ L.ext = p₁ '' L₁.ext ∪ p₂ '' L₂.ext := by
  let g : (ι ⊕ κ) × Circle × Disc → M := fun x =>
    Sum.elim (fun i => p₁ (L₁.toFun (i, x.2))) (fun i => p₂ (L₂.toFun (i, x.2))) x.1
  have htube : (g '' {x | ‖(x.2.2 : ℂ)‖ < 1})ᶜ = p₁ '' L₁.ext ∪ p₂ '' L₂.ext := by
    ext y
    constructor
    · intro hy
      rcases cov y with ⟨a, rfl⟩ | ⟨b, rfl⟩
      · refine Or.inl ⟨a, ?_, rfl⟩
        rintro ⟨x, hx, rfl⟩
        exact hy ⟨(Sum.inl x.1, x.2), hx, rfl⟩
      · refine Or.inr ⟨b, ?_, rfl⟩
        rintro ⟨x, hx, rfl⟩
        exact hy ⟨(Sum.inr x.1, x.2), hx, rfl⟩
    · rintro (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩) ⟨⟨i | i, x⟩, hx, he⟩
      · exact ha ⟨(i, x), hx, c₁.injective he⟩
      · exact d₂ _ _ he
      · exact d₁ _ _ he
      · exact hb ⟨(i, x), hx, c₂.injective he⟩
  refine ⟨⟨g, ?_, ?_, ?_⟩, fun _ _ => rfl, fun _ _ => rfl, htube⟩
  · have h3 : Continuous fun y : ι × (Circle × Disc) => p₁ (L₁.toFun y) := c₁.continuous.comp L₁.cont
    have h4 : Continuous fun y : κ × (Circle × Disc) => p₂ (L₂.toFun y) := c₂.continuous.comp L₂.cont
    have h5 := (h3.sumElim h4).comp (Homeomorph.sumProdDistrib (X := ι) (Y := κ) (Z := Circle × Disc)).continuous
    refine h5.congr ?_
    rintro ⟨i | i, x⟩ <;> rfl
  · rintro ⟨i | i, x⟩ ⟨j | j, y⟩ h
    · have := L₁.inj (c₁.injective h); simp only [Prod.mk.injEq] at this ⊢; exact ⟨congrArg _ this.1, this.2⟩
    · exact absurd h (d₁ _ _)
    · exact absurd h (d₂ _ _)
    · have := L₂.inj (c₂.injective h); simp only [Prod.mk.injEq] at this ⊢; exact ⟨congrArg _ this.1, this.2⟩
  · rw [← isClosed_compl_iff, htube]
    exact (c₁.isClosedMap _ L₁.isClosed_ext).union (c₂.isClosedMap _ L₂.isClosed_ext)

/-- **Gluing.** Let `M` be the union of the images of closed injective maps `p₁`, `p₂`, and similarly `M'`. Surgery maps on the pieces
whose links avoid the other piece, and that agree on the common part, glue to a surgery map. -/
theorem SurgeryMap.glue {L₁ : FramedLink ι N₁} {L₁' : FramedLink ι N₁'} {f₁ : N₁ → N₁'} (h₁ : SurgeryMap L₁ L₁' f₁)
    {L₂ : FramedLink κ N₂} {L₂' : FramedLink κ N₂'} {f₂ : N₂ → N₂'} (h₂ : SurgeryMap L₂ L₂' f₂)
    {p₁ : N₁ → M} {p₂ : N₂ → M} {p₁' : N₁' → M'} {p₂' : N₂' → M'}
    (c₁ : Topology.IsClosedEmbedding p₁) (c₂ : Topology.IsClosedEmbedding p₂)
    (c₁' : Topology.IsClosedEmbedding p₁') (c₂' : Topology.IsClosedEmbedding p₂')
    (cov : ∀ x, (∃ a, p₁ a = x) ∨ ∃ b, p₂ b = x) (cov' : ∀ x, (∃ a, p₁' a = x) ∨ ∃ b, p₂' b = x)
    (d₁ : ∀ x b, p₁ (L₁.toFun x) ≠ p₂ b) (d₂ : ∀ x a, p₂ (L₂.toFun x) ≠ p₁ a)
    (d₁' : ∀ x b, p₁' (L₁'.toFun x) ≠ p₂' b) (d₂' : ∀ x a, p₂' (L₂'.toFun x) ≠ p₁' a)
    {F : M → M'} (F₁ : ∀ a ∈ L₁.ext, F (p₁ a) = p₁' (f₁ a)) (F₂ : ∀ b ∈ L₂.ext, F (p₂ b) = p₂' (f₂ b))
    (hF : ∀ a ∈ L₁.ext, ∀ b ∈ L₂.ext, p₁' (f₁ a) = p₂' (f₂ b) → p₁ a = p₂ b) :
    ∃ (L : FramedLink (ι ⊕ κ) M) (L' : FramedLink (ι ⊕ κ) M'), SurgeryMap L L' F ∧
      (∀ i x, L.toFun (Sum.inl i, x) = p₁ (L₁.toFun (i, x))) ∧ (∀ i x, L.toFun (Sum.inr i, x) = p₂ (L₂.toFun (i, x))) ∧
      (∀ i x, L'.toFun (Sum.inl i, x) = p₁' (L₁'.toFun (i, x))) ∧
      ∀ i x, L'.toFun (Sum.inr i, x) = p₂' (L₂'.toFun (i, x)) := by
  obtain ⟨L, l1, l2, l3⟩ := FramedLink.exists_sum L₁ L₂ c₁ c₂ cov d₁ d₂
  obtain ⟨L', l1', l2', l3'⟩ := FramedLink.exists_sum L₁' L₂' c₁' c₂' cov' d₁' d₂'
  refine ⟨L, L', ⟨?_, ⟨?_, ?_, ?_⟩, ?_⟩, l1, l2, l1', l2'⟩
  · rw [l3]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (c₁.isClosedMap _ L₁.isClosed_ext) (c₂.isClosedMap _ L₂.isClosed_ext)
    · exact (c₁.isEmbedding.isInducing.continuousOn_image_iff).2
        ((c₁'.continuous.comp_continuousOn h₁.contOn).congr fun a ha => F₁ a ha)
    · exact (c₂.isEmbedding.isInducing.continuousOn_image_iff).2
        ((c₂'.continuous.comp_continuousOn h₂.contOn).congr fun a ha => F₂ a ha)
  · rw [l3, l3']
    rintro _ (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩)
    · rw [F₁ a ha]; exact Or.inl ⟨_, h₁.bij.mapsTo ha, rfl⟩
    · rw [F₂ b hb]; exact Or.inr ⟨_, h₂.bij.mapsTo hb, rfl⟩
  · rw [l3]
    rintro _ (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩) _ (⟨a', ha', rfl⟩ | ⟨b', hb', rfl⟩) h
    · rw [F₁ a ha, F₁ a' ha'] at h; rw [h₁.bij.injOn ha ha' (c₁'.injective h)]
    · rw [F₁ a ha, F₂ b' hb'] at h; exact hF a ha b' hb' h
    · rw [F₂ b hb, F₁ a' ha'] at h; exact (hF a' ha' b hb h.symm).symm
    · rw [F₂ b hb, F₂ b' hb'] at h; rw [h₂.bij.injOn hb hb' (c₂'.injective h)]
  · rw [l3, l3']
    rintro _ (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩)
    · obtain ⟨x, hx, rfl⟩ := h₁.bij.surjOn ha; exact ⟨p₁ x, Or.inl ⟨x, hx, rfl⟩, F₁ x hx⟩
    · obtain ⟨x, hx, rfl⟩ := h₂.bij.surjOn hb; exact ⟨p₂ x, Or.inr ⟨x, hx, rfl⟩, F₂ x hx⟩
  · rintro (i | i) z w
    · rw [l1, l1', F₁ _ (L₁.rim_mem_ext _ _ _), h₁.swap]
    · rw [l2, l2', F₂ _ (L₂.rim_mem_ext _ _ _), h₂.swap]

/-- The empty link. -/
def FramedLink.empty (ι M : Type*) [TopologicalSpace ι] [TopologicalSpace M] [IsEmpty ι] : FramedLink ι M where
  toFun x := isEmptyElim x.1
  cont := continuous_of_const fun x => isEmptyElim x.1
  inj x := isEmptyElim x.1
  isOpen_tube := by
    have : ({x : ι × Circle × Disc | ‖(x.2.2 : ℂ)‖ < 1}) = ∅ := Set.eq_empty_of_forall_notMem fun x => isEmptyElim x.1
    rw [this, image_empty]
    exact isOpen_empty

theorem FramedLink.ext_empty [IsEmpty ι] (L : FramedLink ι M) : L.ext = univ := by
  rw [FramedLink.ext, FramedLink.tube, compl_univ_iff, image_eq_empty]
  exact Set.eq_empty_of_forall_notMem fun x => isEmptyElim x.1

/-- A homeomorphism is a surgery map on the empty link. -/
theorem SurgeryMap.of_homeomorph [IsEmpty ι] (L : FramedLink ι M) (L' : FramedLink ι M') (h : M ≃ₜ M') :
    SurgeryMap L L' h where
  contOn := h.continuous.continuousOn
  bij := by rw [L.ext_empty, L'.ext_empty]; exact h.bijective.bijOn_univ
  swap i := isEmptyElim i

end QOU.Core.DehnSurgery
