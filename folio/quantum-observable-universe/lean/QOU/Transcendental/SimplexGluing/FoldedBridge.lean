import QOU.Transcendental.SimplexGluing.FanZip
import QOU.Transcendental.SimplexGluing.OffStrands
import QOU.Transcendental.SimplexGluing.PillowSlope

/-!
# SimplexGluing: a product with both ends folded along curves is the closed-up product without the link

* `exists_folded_bridge`: let the two ends of `(pillowcase without corners) × [0, 1]` be folded along the strips of
  `isFan_pillow`, moved by two homeomorphisms `T₀` and `T₁` of the pillowcase that take the curves `2 x + y = const`
  to those of the slopes `k₀` and `k₁`. The quotient is `Bridge ℝ k₀ k₁` without the four strands over the corners.

Archimedean step: T3 `exists_folded_bridge`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The folded product is the closed-up product without the link.** -/
theorem exists_folded_bridge {T₀ T₁ : Pillowcase ℝ ≃ Pillowcase ℝ} (c₀ : Continuous T₀) (c₁ : Continuous T₁)
    (hT₀ : ∀ z, (T₀ z).IsCorner ↔ z.IsCorner) (hT₁ : ∀ z, (T₁ z).IsCorner ↔ z.IsCorner) {m₀ n₀ m n : ℤ}
    (k₀ : ∀ z z', Pillowcase.slopeSetoid ℝ m₀ n₀ (T₀ z) (T₀ z') ↔ Pillowcase.slopeSetoid ℝ 2 1 z z')
    (k₁ : ∀ z z', Pillowcase.slopeSetoid ℝ m n (T₁ z) (T₁ z') ↔ Pillowcase.slopeSetoid ℝ 2 1 z z')
    {r₀ r₁ : OpenPillow → OpenPillow → Prop}
    (h₀ : ∀ z z', Relation.EqvGen r₀ z z' ↔ (isFan_pillow.1.transport T₀ hT₀).fold z.1 z'.1)
    (h₁ : ∀ z z', Relation.EqvGen r₁ z z' ↔ (isFan_pillow.1.transport T₁ hT₁).fold z.1 z'.1) :
    Nonempty (Folded (fun _ : OpenPillow => (1 : ℝ)) r₀ r₁ ≃ₜ {y : Bridge ℝ m₀ n₀ m n // ¬y.IsLink}) := by
  obtain ⟨hC, agree⟩ := pillow_slope
  obtain ⟨cm, -, t2, -⟩ := pillow_topology
  have cE := isFan_pillow.2.1
  have comp : CompactSpace (Pillowcase ℝ) := by
    refine ⟨?_⟩
    have : (univ : Set (Pillowcase ℝ)) =
        ⋃ i, (fun p : ℝ × ℝ => stripE i p.1 p.2) '' (Icc 0 1 ×ˢ Icc 0 1) := by
      refine (eq_univ_of_forall fun z => ?_).symm
      obtain ⟨i, u, X, a, b, c, d, e⟩ := isFan_pillow.1.surj z
      exact mem_iUnion.2 ⟨i, (u, X), ⟨⟨a, b⟩, c, d⟩, e⟩
    rw [this]
    exact isCompact_iUnion fun i => (isCompact_Icc.prod isCompact_Icc).image (cE i)
  let C : Pillowcase ℝ → Prop := fun z => z.IsCorner
  -- One end.
  have one : ∀ {T : Pillowcase ℝ ≃ Pillowcase ℝ} (cT : Continuous T) (hT : ∀ z, (T z).IsCorner ↔ z.IsCorner)
      {a b : ℤ}, (∀ z z', Pillowcase.slopeSetoid ℝ a b (T z) (T z') ↔ Pillowcase.slopeSetoid ℝ 2 1 z z') →
      IsClosed {p : Pillowcase ℝ × Pillowcase ℝ | (isFan_pillow.1.transport T hT).fold p.1 p.2} ∧
      IsClosed {p : Pillowcase ℝ × Pillowcase ℝ | (isFan_pillow.1.transport T hT).collapse p.1 p.2} ∧
      AgreeOff C (isFan_pillow.1.transport T hT).collapse (Pillowcase.slopeSetoid ℝ a b) ∧
      (∀ {k z}, C k → (isFan_pillow.1.transport T hT).fold k z → C z) ∧
      ∀ D : Setoid (Pillowcase ℝ), IsClosed {p : Pillowcase ℝ × Pillowcase ℝ | D p.1 p.2} →
        Nonempty (OffStrand ℝ C (isFan_pillow.1.transport T hT).collapse D ≃ₜ
          OffStrand ℝ C (isFan_pillow.1.transport T hT).fold D) := by
    intro T cT hT a b hk
    have hF := isFan_pillow.1.transport T hT
    have cE' : ∀ i, Continuous fun p : ℝ × ℝ => T (stripE i p.1 p.2) := fun i => cT.comp (cE i)
    obtain ⟨hf, hc⟩ := hF.isClosed_relations hC cE'
    have ag : AgreeOff C hF.collapse (Pillowcase.slopeSetoid ℝ a b) := by
      have tr : ∀ z z', hF.collapse z z' ↔ isFan_pillow.1.collapse (T.symm z) (T.symm z') := fun z z' => by
        have := (isFan_pillow.1.transport_iff T hT (T.symm z) (T.symm z')).2
        rwa [T.apply_symm_apply, T.apply_symm_apply] at this
      have tk : ∀ z z', Pillowcase.slopeSetoid ℝ a b z z' ↔
          Pillowcase.slopeSetoid ℝ 2 1 (T.symm z) (T.symm z') := fun z z' => by
        have := hk (T.symm z) (T.symm z')
        rwa [T.apply_symm_apply, T.apply_symm_apply] at this
      have cor : ∀ z, (∃ k, k.IsCorner ∧ Pillowcase.slopeSetoid ℝ 2 1 k (T.symm z)) →
          ∃ k, C k ∧ Pillowcase.slopeSetoid ℝ a b k z := by
        rintro z ⟨k, c, e⟩
        exact ⟨T k, (hT k).2 c, (tk _ _).2 (by rwa [T.symm_apply_apply])⟩
      exact ⟨fun z z' h => (tr _ _).2 (agree.1 _ _ ((tk _ _).1 h)), fun z z' h =>
        (agree.2 _ _ ((tr _ _).1 h)).imp (tk _ _).2 (And.imp (cor z) (cor z'))⟩
    refine ⟨hf, hc, ag, ?_, fun D hD => ?_⟩
    · rintro k z c (⟨-, a⟩ | ⟨i, i', u, X, h0, h1, x0, x1, rfl, rfl, p⟩)
      · exact a
      · exact hF.corner_pair h0 h1 x0 x1 p c
    · obtain ⟨e, ce, ce', he⟩ := hF.exists_zip_homeo hC cE' hD
      exact ⟨⟨e.subtypeEquiv fun q => ⟨fun ⟨x, hx, h⟩ => by
          obtain ⟨y, hy⟩ := Quotient.exists_rep (e q)
          subst h
          exact ⟨y, fun h => hx ((he x y hy.symm).2 h), hy⟩, fun ⟨y, hy, h⟩ => by
          obtain ⟨x, rfl⟩ := Quotient.exists_rep q
          exact ⟨x, fun h' => hy ((he x y h.symm).1 h'), rfl⟩⟩,
        (ce.comp continuous_subtype_val).subtype_mk _, (ce'.comp continuous_subtype_val).subtype_mk _⟩⟩
  obtain ⟨f₀, l₀, a₀, s₀, z₀⟩ := one c₀ hT₀ k₀
  obtain ⟨f₁, l₁, a₁, s₁, z₁⟩ := one c₁ hT₁ k₁
  set F₀ := (isFan_pillow.1.transport T₀ hT₀).fold
  set F₁ := (isFan_pillow.1.transport T₁ hT₁).fold
  set K₀ := (isFan_pillow.1.transport T₀ hT₀).collapse
  set K₁ := (isFan_pillow.1.transport T₁ hT₁).collapse
  -- The folded product is an open part of the quotient.
  have open_part : Nonempty (Folded (fun _ : OpenPillow => (1 : ℝ)) r₀ r₁ ≃ₜ OffStrand ℝ C F₀ F₁) := by
    let ι : Under (fun _ : OpenPillow => (1 : ℝ)) → Under fun _ : Pillowcase ℝ => (1 : ℝ) := fun x =>
      ⟨(x.1.1.1, x.1.2), x.2⟩
    have d1 : Continuous fun x : Under fun _ : Pillowcase ℝ => (1 : ℝ) => x.1.1 :=
      continuous_fst.comp continuous_subtype_val
    have cι : Continuous ι := ((continuous_subtype_val.comp (continuous_fst.comp continuous_subtype_val)).prodMk
      (continuous_snd.comp continuous_subtype_val)).subtype_mk _
    have on : ∀ {x : Under fun _ : Pillowcase ℝ => (1 : ℝ)}, OnStrand C F₀ F₁ x → C x.1.1 := by
      rintro x (h | ⟨-, k, c, h⟩ | ⟨-, k, c, h⟩)
      · exact h
      · exact s₀ c h
      · exact s₁ c h
    have off : ∀ x, ¬OnStrand C F₀ F₁ (ι x) := fun x h => x.1.1.2 (on h)
    have lift : ∀ y, ¬C y.1.1 → ∃ x, ι x = y := fun y h => ⟨⟨(⟨y.1.1, h⟩, y.1.2), y.2⟩, rfl⟩
    have hι : IsOpenEmbedding ι := by
      refine ⟨⟨.of_comp cι continuous_subtype_val
        ((IsInducing.subtypeVal.prodMap IsInducing.id).comp IsInducing.subtypeVal), fun x x' h => ?_⟩, ?_⟩
      · have h' := Prod.mk.inj (congrArg Subtype.val h)
        exact Subtype.ext (Prod.ext (Subtype.ext h'.1) h'.2)
      · convert (hC.preimage d1).isOpen_compl using 1
        ext y
        exact ⟨by rintro ⟨x, rfl⟩; exact x.1.1.2, lift y⟩
    have push : ∀ {r : OpenPillow → OpenPillow → Prop} (g : OpenPillow → Under fun _ : OpenPillow => (1 : ℝ)),
        (∀ z z', r z z' → FoldRel (fun _ => (1 : ℝ)) r₀ r₁ (g z) (g z')) → ∀ z z', Relation.EqvGen r z z' →
          Relation.EqvGen (FoldRel (fun _ => (1 : ℝ)) r₀ r₁) (g z) (g z') := by
      intro r g hg z z' h
      induction h with
      | rel _ _ h => exact .rel _ _ (hg _ _ h)
      | refl => exact .refl _
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih ih' => exact ih.trans _ _ _ ih'
    let s := strandSetoid (R := ℝ) C F₀ F₁
    obtain ⟨e, ce, ce', -⟩ := exists_open_quotient hι s (FoldRel (fun _ => (1 : ℝ)) r₀ r₁) (fun x x' => by
      constructor
      · intro h
        induction h with
        | rel x y h =>
          rcases h with ⟨h, a, b⟩ | ⟨h, a, b⟩
          · exact .inr (.inl ⟨(h₀ _ _).1 (.rel _ _ h), a, b⟩)
          · exact .inr (.inr (.inl ⟨(h₁ _ _).1 (.rel _ _ h), a, b⟩))
        | refl => exact s.refl' _
        | symm _ _ _ ih => exact s.symm' ih
        | trans _ _ _ _ _ ih ih' => exact s.trans' ih ih'
      · rintro (h | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, -⟩)
        · rw [hι.injective h]; exact .refl _
        · obtain ⟨⟨z, t⟩, hx⟩ := x
          obtain ⟨⟨z', t'⟩, hx'⟩ := x'
          obtain rfl : t = 0 := a
          obtain rfl : t' = 0 := b
          exact push (fun z => ⟨(z, 0), le_rfl, zero_le_one⟩) (fun _ _ h => .inl ⟨h, rfl, rfl⟩) _ _ ((h₀ z z').2 h)
        · obtain ⟨⟨z, t⟩, hx⟩ := x
          obtain ⟨⟨z', t'⟩, hx'⟩ := x'
          obtain rfl : t = 1 := a
          obtain rfl : t' = 1 := b
          exact push (fun z => ⟨(z, 1), zero_le_one, le_rfl⟩) (fun _ _ h => .inr ⟨h, rfl, rfl⟩) _ _ ((h₁ z z').2 h)
        · exact absurd h (off x))
      fun x y h => lift y fun c => off x (onStrand_of_rel (s.symm' h) (.inl c))
    have p : (fun q : Quotient s => ∃ x, Quotient.mk s (ι x) = q) =
        fun q => ∃ x, ¬OnStrand C F₀ F₁ x ∧ Quotient.mk _ x = q := funext fun q => propext
      ⟨fun ⟨x, h⟩ => ⟨ι x, off x, h⟩, fun ⟨y, a, h⟩ => by
        obtain ⟨x, rfl⟩ := lift y fun c => a (.inl c)
        exact ⟨x, h⟩⟩
    have E : Nonempty (Folded (fun _ : OpenPillow => (1 : ℝ)) r₀ r₁ ≃ₜ
        {q : Quotient s // ∃ x, Quotient.mk s (ι x) = q}) := ⟨⟨e, ce, ce'⟩⟩
    rw [p] at E
    exact E
  obtain ⟨on, eq⟩ := strandSetoid_congr (R := ℝ) a₀ a₁
  have cl : IsClosed {x : Under fun _ : Pillowcase ℝ => (1 : ℝ) |
      OnStrand C (Pillowcase.slopeSetoid ℝ m₀ n₀) (Pillowcase.slopeSetoid ℝ m n) x} := by
    rw [← on]
    let c : Under fun _ : Pillowcase ℝ => (1 : ℝ) :=
      ⟨(Pillowcase.mk (0, 0), 0), le_rfl, zero_le_one⟩
    have hc : OnStrand C K₀ K₁ c := .inl (Pillowcase.isCorner_mk.2 ⟨0, 0, by simp⟩)
    convert (isClosed_strandSetoid hC l₀ l₁).preimage (Continuous.prodMk_right c) using 1
    ext x
    exact ⟨fun h => .inr (.inr (.inr ⟨hc, h⟩)), fun h => onStrand_of_rel h hc⟩
  obtain ⟨g₁⟩ := open_part
  obtain ⟨g₂⟩ := (off_strands C F₀ F₁).1
  obtain ⟨g₃⟩ := z₁ F₀ f₀
  obtain ⟨g₄⟩ := (off_strands C K₁ F₀).1
  obtain ⟨g₅⟩ := z₀ K₁ l₁
  have g₆ := (off_strands C _ _).2 cl
  unfold OffStrand at g₆ g₅
  rw [← on, ← eq] at g₆
  obtain ⟨g₆⟩ := g₆
  exact ⟨((((g₁.trans g₂).trans g₃.symm).trans g₄).trans g₅.symm).trans g₆⟩

end QOU.Core.SimplexGluing
