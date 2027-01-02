import QOU.Core.FanSlope
import QOU.Core.SlopeRelation
import QOU.Transcendental.SimplexGluing.DrawnTriangle
import QOU.Transcendental.SimplexGluing.FanZip
import QOU.Transcendental.SimplexGluing.OffStrands
import QOU.Transcendental.SimplexGluing.PillowCompact

/-!
# SimplexGluing: a product with both ends folded along strips is the closed-up product without the link

* `exists_fan_bridge`: let the two ends of `(pillowcase without corners) × [0, 1]` be folded along the strips of two surfaces cut into strips, whose strips
  fill the curves of the slopes `k₀` and `k₁`. The quotient is `Bridge ℝ k₀ k₁` without the four strands over the corners.

Archimedean step: T3 `exists_fan_bridge`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The folded product is the closed-up product without the link.** -/
theorem exists_fan_bridge (hC : IsClosed {z : Pillowcase ℝ | z.IsCorner}) {I₀ I₁ : Type} [Finite I₀] [Finite I₁]
    {E₀ : I₀ → ℝ → ℝ → Pillowcase ℝ} {b₀ : I₀ → I₀} {d₀ : I₀ → ℝ → Prop} (hF₀ : IsFan (fun z : Pillowcase ℝ => z.IsCorner) E₀ b₀ d₀)
    (c₀ : ∀ i, Continuous fun p : ℝ × ℝ => E₀ i p.1 p.2)
    {E₁ : I₁ → ℝ → ℝ → Pillowcase ℝ} {b₁ : I₁ → I₁} {d₁ : I₁ → ℝ → Prop} (hF₁ : IsFan (fun z : Pillowcase ℝ => z.IsCorner) E₁ b₁ d₁)
    (c₁ : ∀ i, Continuous fun p : ℝ × ℝ => E₁ i p.1 p.2) {m₀ n₀ m n : ℤ}
    (a₀ : AgreeOff (fun z : Pillowcase ℝ => z.IsCorner) hF₀.collapse (Pillowcase.slopeSetoid ℝ m₀ n₀))
    (a₁ : AgreeOff (fun z : Pillowcase ℝ => z.IsCorner) hF₁.collapse (Pillowcase.slopeSetoid ℝ m n))
    {r₀ r₁ : OpenPillow → OpenPillow → Prop}
    (h₀ : ∀ z z', Relation.EqvGen r₀ z z' ↔ hF₀.fold z.1 z'.1) (h₁ : ∀ z z', Relation.EqvGen r₁ z z' ↔ hF₁.fold z.1 z'.1) :
    Nonempty (Folded (fun _ : OpenPillow => (1 : ℝ)) r₀ r₁ ≃ₜ {y : Bridge ℝ m₀ n₀ m n // ¬y.IsLink}) := by
  obtain ⟨cm, -, t2, -⟩ := pillow_topology
  let C : Pillowcase ℝ → Prop := fun z => z.IsCorner
  -- One end.
  have one : ∀ {I : Type} [Finite I] {E : I → ℝ → ℝ → Pillowcase ℝ} {b : I → I} {d : I → ℝ → Prop} (hF : IsFan C E b d)
      (cE : ∀ i, Continuous fun p : ℝ × ℝ => E i p.1 p.2),
      IsClosed {p : Pillowcase ℝ × Pillowcase ℝ | hF.fold p.1 p.2} ∧ IsClosed {p : Pillowcase ℝ × Pillowcase ℝ | hF.collapse p.1 p.2} ∧
      (∀ {k z}, C k → hF.fold k z → C z) ∧
      ∀ D : Setoid (Pillowcase ℝ), IsClosed {p : Pillowcase ℝ × Pillowcase ℝ | D p.1 p.2} →
        Nonempty (OffStrand ℝ C hF.collapse D ≃ₜ OffStrand ℝ C hF.fold D) := by
    intro I _ E b d hF cE
    obtain ⟨hf, hc⟩ := hF.isClosed_relations hC cE
    refine ⟨hf, hc, ?_, fun D hD => ?_⟩
    · rintro k z c (⟨-, a⟩ | ⟨i, i', u, X, h0, h1, x0, x1, rfl, rfl, p⟩)
      · exact a
      · exact hF.corner_pair h0 h1 x0 x1 p c
    · obtain ⟨e, ce, ce', he⟩ := hF.exists_zip_homeo hC cE hD
      exact ⟨⟨e.subtypeEquiv fun q => ⟨fun ⟨x, hx, h⟩ => by
          obtain ⟨y, hy⟩ := Quotient.exists_rep (e q)
          subst h
          exact ⟨y, fun h => hx ((he x y hy.symm).2 h), hy⟩, fun ⟨y, hy, h⟩ => by
          obtain ⟨x, rfl⟩ := Quotient.exists_rep q
          exact ⟨x, fun h' => hy ((he x y h.symm).1 h'), rfl⟩⟩,
        (ce.comp continuous_subtype_val).subtype_mk _, (ce'.comp continuous_subtype_val).subtype_mk _⟩⟩
  obtain ⟨f₀, l₀, s₀, z₀⟩ := one hF₀ c₀
  obtain ⟨f₁, l₁, s₁, z₁⟩ := one hF₁ c₁
  set F₀ := hF₀.fold
  set F₁ := hF₁.fold
  set K₀ := hF₀.collapse
  set K₁ := hF₁.collapse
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
