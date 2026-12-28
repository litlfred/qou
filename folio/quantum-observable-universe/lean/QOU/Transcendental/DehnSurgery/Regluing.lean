import QOU.Transcendental.DehnSurgery.Twist

/-!
# Regluing by Dehn twists is a surgery

**Theorem** (`exists_surgery_of_regluing`). Let the space `M` be glued from `X` and `Y` along `S`, where `S` has a collar in
`X`, and let `M'` be glued from the same pieces after a product of Dehn twists `τ` of `S`. Then `M'` is an integral surgery
on a framed link in `M`.

This is the topological step in the surgery theorem of Lickorish and Wallace. The components of the link lie at different
levels of the collar, so no general position is needed.

Archimedean step: T3 `exists_surgery_of_regluing`

-- Ref: [e-lei-li2013] Q. E, F. Lei, F. Li, A proof of Lickorish and Wallace's theorem, arXiv:1306.1376.
-/

set_option autoImplicit false

namespace QOU.Core.DehnSurgery

open Set unitInterval

variable {S : Type*} [TopologicalSpace S]

/-- `M` is glued from the closed pieces `X` and `Y` along `S`. For compact Hausdorff spaces this says that `M` is the
quotient of the disjoint union in which `i s` and `j s` are identified. -/
structure IsGluing {X Y M : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace M] (i : S → X) (j : S → Y)
    (a : X → M) (b : Y → M) : Prop where
  left : Topology.IsClosedEmbedding a
  right : Topology.IsClosedEmbedding b
  cover : ∀ x, (∃ y, a y = x) ∨ ∃ y, b y = x
  eq_iff : ∀ x y, a x = b y ↔ ∃ s, i s = x ∧ j s = y

/-- **Regluing by a product of twists is a surgery.** Let `S` have the collar `c` in `X`. If `M` is glued from `X` and `Y`
along `S`, and `M'` is glued from them after the product of twists `τ`, then `M'` is an integral surgery on a framed link in
`M`. -/
theorem exists_surgery_of_regluing {X Y M M' : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace M]
    [TopologicalSpace M'] [CompactSpace S] [T2Space S] [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    [T2Space M] [T2Space M'] {c : S × I → X} (hc : Continuous c) (hci : Function.Injective c)
    (hco : IsOpen (c '' {x | x.2 ≠ 0})) {j : S → Y} {τ : S ≃ₜ S} (hτ : IsTwistProduct τ) {a : X → M} {b : Y → M}
    (h : IsGluing (fun s => c (s, 1)) j a b) {a' : X → M'} {b' : Y → M'} (h' : IsGluing (fun s => c (τ s, 1)) j a' b') :
    ∃ n, IsSurgery (Fin n) M M' := by
  obtain ⟨n, L₁, L₁', f₁, h₁, a1, a2, a3, a4⟩ := exists_collarSurgery hτ
  refine ⟨n, ?_⟩
  let X₀ : Set X := (c '' {x | x.2 ≠ 0})ᶜ
  haveI : CompactSpace X₀ := isCompact_iff_compactSpace.1 hco.isClosed_compl.isCompact
  let p₁ : S × I → M := a ∘ c
  let p₁' : S × I → M' := a' ∘ c
  let p₂ : X₀ ⊕ Y → M := Sum.elim (fun x => a x) b
  let p₂' : X₀ ⊕ Y → M' := Sum.elim (fun x => a' x) b'
  have hX₀ : ∀ (x : X₀) s t, c (s, t) = x → t = 0 := fun x s t hx => by
    by_contra ht
    exact x.2 ⟨(s, t), ht, hx⟩
  have i₁ : Function.Injective p₁ := h.left.injective.comp hci
  have c₁ : Topology.IsClosedEmbedding p₁ := (h.left.continuous.comp hc).isClosedEmbedding i₁
  have c₁' : Topology.IsClosedEmbedding p₁' :=
    (h'.left.continuous.comp hc).isClosedEmbedding (h'.left.injective.comp hci)
  have h10 : (1 : I) ≠ 0 := one_ne_zero
  have i₂ : Function.Injective p₂ := by
    rintro (x | x) (y | y) hxy
    · exact congrArg Sum.inl (Subtype.ext (h.left.injective hxy))
    · obtain ⟨s, hs, -⟩ := (h.eq_iff _ _).1 hxy; exact absurd (hX₀ x _ _ hs) h10
    · obtain ⟨s, hs, -⟩ := (h.eq_iff _ _).1 hxy.symm; exact absurd (hX₀ y _ _ hs) h10
    · exact congrArg Sum.inr (h.right.injective hxy)
  have i₂' : Function.Injective p₂' := by
    rintro (x | x) (y | y) hxy
    · exact congrArg Sum.inl (Subtype.ext (h'.left.injective hxy))
    · obtain ⟨s, hs, -⟩ := (h'.eq_iff _ _).1 hxy; exact absurd (hX₀ x _ _ hs) h10
    · obtain ⟨s, hs, -⟩ := (h'.eq_iff _ _).1 hxy.symm; exact absurd (hX₀ y _ _ hs) h10
    · exact congrArg Sum.inr (h'.right.injective hxy)
  have c₂ : Topology.IsClosedEmbedding p₂ :=
    ((h.left.continuous.comp continuous_subtype_val).sumElim h.right.continuous).isClosedEmbedding i₂
  have c₂' : Topology.IsClosedEmbedding p₂' :=
    ((h'.left.continuous.comp continuous_subtype_val).sumElim h'.right.continuous).isClosedEmbedding i₂'
  -- a point of the collar in the other piece
  have hcom : ∀ s t y, p₁ (s, t) = p₂ y → t = 0 ∨ t = 1 := by
    rintro s t (y | y) hy
    · exact Or.inl (hX₀ y s t (h.left.injective hy))
    · obtain ⟨s', hs, -⟩ := (h.eq_iff _ _).1 hy; exact Or.inr (congrArg Prod.snd (hci hs)).symm
  have hcom' : ∀ s t y, p₁' (s, t) = p₂' y → t = 0 ∨ t = 1 := by
    rintro s t (y | y) hy
    · exact Or.inl (hX₀ y s t (h'.left.injective hy))
    · obtain ⟨s', hs, -⟩ := (h'.eq_iff _ _).1 hy; exact Or.inr (congrArg Prod.snd (hci hs)).symm
  have cov : ∀ x, (∃ y, p₁ y = x) ∨ ∃ y, p₂ y = x := fun x => by
    rcases h.cover x with ⟨y, rfl⟩ | ⟨y, rfl⟩
    · by_cases hy : y ∈ c '' {x | x.2 ≠ 0}
      · obtain ⟨z, -, rfl⟩ := hy; exact Or.inl ⟨z, rfl⟩
      · exact Or.inr ⟨Sum.inl ⟨y, hy⟩, rfl⟩
    · exact Or.inr ⟨Sum.inr y, rfl⟩
  have cov' : ∀ x, (∃ y, p₁' y = x) ∨ ∃ y, p₂' y = x := fun x => by
    rcases h'.cover x with ⟨y, rfl⟩ | ⟨y, rfl⟩
    · by_cases hy : y ∈ c '' {x | x.2 ≠ 0}
      · obtain ⟨z, -, rfl⟩ := hy; exact Or.inl ⟨z, rfl⟩
      · exact Or.inr ⟨Sum.inl ⟨y, hy⟩, rfl⟩
    · exact Or.inr ⟨Sum.inr y, rfl⟩
  have e0 : ∀ L : FramedLink (Fin n) (S × I), (∀ x, (L.toFun x).2 ∈ Ioo (0 : I) 1) → ∀ x, (x, (0 : I)) ∈ L.ext :=
    fun L hL x => L.mem_ext_of_forall_ne fun y hy => by
      have := (hL y).1; rw [hy] at this; exact lt_irrefl _ this
  have e1 : ∀ L : FramedLink (Fin n) (S × I), (∀ x, (L.toFun x).2 ∈ Ioo (0 : I) 1) → ∀ x, (x, (1 : I)) ∈ L.ext :=
    fun L hL x => L.mem_ext_of_forall_ne fun y hy => by
      have := (hL y).2; rw [hy] at this; exact lt_irrefl _ this
  -- the map agrees on the common points
  have hag : ∀ x y, p₁ x = p₂ y → p₁' (f₁ x) = p₂' y := by
    rintro ⟨s, t⟩ (y | y) hy
    · have hy' : c (s, t) = y := h.left.injective hy
      obtain rfl := hX₀ y s t hy'
      rw [a3]; exact congrArg a' hy'
    · obtain ⟨s', hs, hs'⟩ := (h.eq_iff _ _).1 hy
      obtain ⟨rfl, rfl⟩ : s' = s ∧ 1 = t := Prod.mk.inj (hci hs)
      rw [a4]; exact (h'.eq_iff _ _).2 ⟨s', rfl, hs'⟩
  have hag' : ∀ x ∈ L₁.ext, ∀ y, p₁' (f₁ x) = p₂' y → p₁ x = p₂ y := by
    rintro x hx (y | y) hy
    · have hy' : c (f₁ x) = y := h'.left.injective hy
      have h0 := hX₀ y (f₁ x).1 (f₁ x).2 hy'
      have h2 : x = ((f₁ x).1, 0) := h₁.bij.injOn hx (e0 _ a1 _) (by rw [a3, ← h0])
      rw [h2]
      refine congrArg a (Eq.trans ?_ hy')
      rw [← h0]
    · obtain ⟨s', hs, hs'⟩ := (h'.eq_iff _ _).1 hy
      have h0 := hci hs
      have h2 : x = (s', 1) := h₁.bij.injOn hx (e1 _ a1 _) (by rw [a4, ← h0])
      rw [h2]
      exact (h.eq_iff _ _).2 ⟨s', rfl, hs'⟩
  obtain ⟨d⟩ : Nonempty (M → M') := by
    rcases isEmpty_or_nonempty M' with hM | ⟨⟨m⟩⟩
    · refine ⟨fun x => (?_ : False).elim⟩
      rcases h.cover x with ⟨y, -⟩ | ⟨y, -⟩
      exacts [hM.false (a' y), hM.false (b' y)]
    · exact ⟨fun _ => m⟩
  let F : M → M' := Function.extend p₁ (p₁' ∘ f₁) (Function.extend p₂ p₂' d)
  have F₁ : ∀ x, F (p₁ x) = p₁' (f₁ x) := fun x => i₁.extend_apply _ _ x
  have F₂ : ∀ y, F (p₂ y) = p₂' y := fun y => by
    by_cases hy : ∃ x, p₁ x = p₂ y
    · obtain ⟨x, hx⟩ := hy
      rw [← hx, F₁, hag x y hx]
    · exact (Function.extend_apply' _ _ _ hy).trans (i₂.extend_apply _ _ _)
  have hne : ∀ t : I, t ∈ Ioo (0 : I) 1 → ¬ (t = 0 ∨ t = 1) := by
    rintro t ht (rfl | rfl)
    exacts [lt_irrefl _ ht.1, lt_irrefl _ ht.2]
  obtain ⟨L, L', hL, -⟩ := h₁.glue (SurgeryMap.of_homeomorph (.empty (Fin 0) _) (.empty (Fin 0) _) (Homeomorph.refl (X₀ ⊕ Y)))
    c₁ c₂ c₁' c₂' cov cov' (fun x y hy => hne _ (a1 x) (hcom _ _ y hy)) (fun x => isEmptyElim x.1)
    (fun x y hy => hne _ (a2 x) (hcom' _ _ y hy)) (fun x => isEmptyElim x.1) (F := F) (fun x _ => F₁ x) (fun y _ => F₂ y)
    (fun x hx y _ hxy => hag' x hx y hxy)
  exact IsSurgery.reindex { (finSumFinEquiv (m := n) (n := 0)).symm with } ⟨L, L', F, hL⟩

end QOU.Core.DehnSurgery
