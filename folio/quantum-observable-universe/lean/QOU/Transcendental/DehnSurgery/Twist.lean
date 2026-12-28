import QOU.Transcendental.DehnSurgery.TwistModel
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Dehn twists are surgeries

Let `S` be a compact Hausdorff space, for example a closed surface. A *Dehn twist* of `S` is a homeomorphism that is
`(z, s) ↦ (z · exp(2πis), s)` on an embedded annulus `Circle × [0, 1]` and the identity outside (`IsDehnTwist`).

`CollarSurgery ι τ` says that the homeomorphism `τ` of `S` can be put into the collar `S × [0, 1]` by a surgery: outside a
framed link with components `ι` in the interior of the collar there is a homeomorphism that is the identity on `S × 0` and
`τ` on `S × 1`.

**Theorem** (`exists_collarSurgery`). Every product of Dehn twists, of their inverses and of homeomorphisms that are isotopic to the
identity can be put into the collar by a surgery on a framed link.

The components of the link lie at different levels of the collar.

Archimedean step: T3 `exists_collarSurgery`

-- Ref: [e-lei-li2013] Q. E, F. Lei, F. Li, A proof of Lickorish and Wallace's theorem, arXiv:1306.1376.
-/

set_option autoImplicit false

namespace QOU.Core.DehnSurgery

open Set unitInterval

variable {S : Type*} [TopologicalSpace S]

/-- A Dehn twist along an embedded annulus. -/
def IsDehnTwist (τ : S ≃ₜ S) : Prop :=
  ∃ A : Circle × I → S, Continuous A ∧ Function.Injective A ∧ IsOpen (A '' {y | y.2 ∈ Ioo (0 : I) 1}) ∧
    (∀ z s, τ (A (z, s)) = A (z * turn s, s)) ∧ ∀ x, (∀ y, A y ≠ x) → τ x = x

/-- A homeomorphism that is isotopic to the identity. It is enough that a homeomorphism of `S × [0, 1]` restricts to the
identity and to `τ` on the two ends. -/
def IsIsotopicToId (τ : S ≃ₜ S) : Prop :=
  ∃ e : (S × I) ≃ₜ (S × I), (∀ x, e (x, 0) = (x, 0)) ∧ ∀ x, e (x, 1) = (τ x, 1)

/-- The homeomorphism `τ` is put into the collar by a surgery on a framed link in its interior. -/
def CollarSurgery (ι : Type*) [TopologicalSpace ι] (τ : S ≃ₜ S) : Prop :=
  ∃ (L L' : FramedLink ι (S × I)) (f : S × I → S × I), SurgeryMap L L' f ∧ (∀ x, (L.toFun x).2 ∈ Ioo (0 : I) 1) ∧
    (∀ x, (L'.toFun x).2 ∈ Ioo (0 : I) 1) ∧ (∀ x, f (x, 0) = (x, 0)) ∧ ∀ x, f (x, 1) = (τ x, 1)

theorem FramedLink.mem_ext_of_forall_ne {ι M : Type*} [TopologicalSpace ι] [TopologicalSpace M] (L : FramedLink ι M) {x : M}
    (h : ∀ y, L.toFun y ≠ x) : x ∈ L.ext := by
  rintro ⟨y, -, hy⟩; exact h y hy

/-- Change of the index type of the components of a link. -/
theorem FramedLink.exists_reindex {ι κ M : Type*} [TopologicalSpace ι] [TopologicalSpace κ] [TopologicalSpace M] (e : κ ≃ₜ ι)
    (L : FramedLink ι M) : ∃ K : FramedLink κ M, (∀ i x, K.toFun (i, x) = L.toFun (e i, x)) ∧ K.ext = L.ext := by
  have ht : (fun x : κ × Circle × Disc => L.toFun (e x.1, x.2)) '' {x | ‖(x.2.2 : ℂ)‖ < 1} = L.tube := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩; exact ⟨(e x.1, x.2), hx, rfl⟩
    · rintro ⟨x, hx, rfl⟩; exact ⟨(e.symm x.1, x.2), hx, by simp⟩
  refine ⟨⟨fun x => L.toFun (e x.1, x.2), L.cont.comp ((e.continuous.comp continuous_fst).prodMk continuous_snd),
    fun x y hxy => ?_, ht ▸ L.isOpen_tube⟩, fun _ _ => rfl, congrArg compl ht⟩
  have := L.inj hxy
  simp only [Prod.mk.injEq, e.injective.eq_iff] at this
  exact Prod.ext this.1 this.2

/-- Change of the index type of the components of a surgery. -/
theorem IsSurgery.reindex {ι κ M M' : Type*} [TopologicalSpace ι] [TopologicalSpace κ] [TopologicalSpace M]
    [TopologicalSpace M'] (e : κ ≃ₜ ι) (h : IsSurgery ι M M') : IsSurgery κ M M' := by
  obtain ⟨L, L', f, h⟩ := h
  obtain ⟨K, k1, k2⟩ := L.exists_reindex e
  obtain ⟨K', k1', k2'⟩ := L'.exists_reindex e
  exact ⟨K, K', f, k2 ▸ h.contOn, k2 ▸ k2' ▸ h.bij, fun i z w => by rw [k1, k1', h.swap]⟩

/-- Change of the index type of the components of a surgery in the collar. -/
theorem CollarSurgery.reindex {ι κ : Type*} [TopologicalSpace ι] [TopologicalSpace κ] (e : κ ≃ₜ ι) {τ : S ≃ₜ S}
    (h : CollarSurgery ι τ) : CollarSurgery κ τ := by
  obtain ⟨L, L', f, h, h1, h2, h3, h4⟩ := h
  obtain ⟨K, k1, k2⟩ := L.exists_reindex e
  obtain ⟨K', k1', k2'⟩ := L'.exists_reindex e
  exact ⟨K, K', f, ⟨k2 ▸ h.contOn, k2 ▸ k2' ▸ h.bij, fun i z w => by rw [k1, k1', h.swap]⟩, fun x => k1 x.1 x.2 ▸ h1 _,
    fun x => k1' x.1 x.2 ▸ h2 _, h3, h4⟩

/-- An isotopy needs no surgery. -/
theorem IsIsotopicToId.collarSurgery {τ : S ≃ₜ S} (h : IsIsotopicToId τ) : CollarSurgery (Fin 0) τ := by
  obtain ⟨e, h0, h1⟩ := h
  exact ⟨.empty _ _, .empty _ _, e, .of_homeomorph _ _ e, fun x => isEmptyElim x.1, fun x => isEmptyElim x.1, h0, h1⟩

/-- **A Dehn twist is put into the collar by a surgery on one circle.** -/
theorem IsDehnTwist.collarSurgery [CompactSpace S] [T2Space S] {τ : S ≃ₜ S} (h : IsDehnTwist τ) :
    CollarSurgery (Unit ⊕ Fin 0) τ := by
  obtain ⟨A, hA, hinj, hopen, hτ, hτ'⟩ := h
  let O : Set S := A '' {y | y.2 ∈ Ioo (0 : I) 1}
  let p₁ : (Circle × I) × I → S × I := Prod.map A id
  let p₂ : (Oᶜ : Set S) × I → S × I := Prod.map Subtype.val id
  have i₁ : Function.Injective p₁ := hinj.prodMap Function.injective_id
  have c₁ : Topology.IsClosedEmbedding p₁ := (hA.prodMap continuous_id).isClosedEmbedding i₁
  haveI : CompactSpace (Oᶜ : Set S) := isCompact_iff_compactSpace.1 hopen.isClosed_compl.isCompact
  have c₂ : Topology.IsClosedEmbedding p₂ := (continuous_subtype_val.prodMap continuous_id).isClosedEmbedding
    (Subtype.val_injective.prodMap Function.injective_id)
  -- the ends of an interval
  have hends : ∀ s : I, s ∉ Ioo (0 : I) 1 → s = 0 ∨ s = 1 := fun s hs => by
    by_contra hne
    push_neg at hne
    exact hs ⟨unitInterval.pos_iff_ne_zero.2 hne.1, unitInterval.lt_one_iff_ne_one.2 hne.2⟩
  have hO : ∀ z s, A (z, s) ∉ O → s = 0 ∨ s = 1 := fun z s hs => hends s fun h => hs ⟨_, h, rfl⟩
  have hfix : ∀ z s t, A (z, s) ∉ O → twistMap ((z, s), t) = ((z, s), t) := fun z s t hs => by
    simp only [twistMap, u_side (p := (s, t)) (hO z s hs), mul_one]
  have cov : ∀ x, (∃ a, p₁ a = x) ∨ ∃ b, p₂ b = x := by
    rintro ⟨x, t⟩
    by_cases hx : x ∈ O
    · obtain ⟨y, -, rfl⟩ := hx; exact Or.inl ⟨(y, t), rfl⟩
    · exact Or.inr ⟨(⟨x, hx⟩, t), rfl⟩
  have dis : ∀ L : FramedLink Unit ((Circle × I) × I), (∀ x, (L.toFun x).1.2 ∈ Ioo (0 : I) 1) → ∀ x b, p₁ (L.toFun x) ≠ p₂ b :=
    fun L hL x b hb => b.1.2 ⟨(L.toFun x).1, hL x, congrArg Prod.fst hb⟩
  let F : S × I → S × I := Function.extend p₁ (p₁ ∘ twistMap) id
  have F₁ : ∀ a, F (p₁ a) = p₁ (twistMap a) := fun a => i₁.extend_apply _ _ a
  have F₂ : ∀ b, F (p₂ b) = p₂ b := fun b => by
    by_cases hb : ∃ a, p₁ a = p₂ b
    · obtain ⟨⟨⟨z, s⟩, t⟩, ha⟩ := hb
      have h1 : A (z, s) = b.1 := congrArg Prod.fst ha
      rw [← ha, F₁, hfix z s t (h1 ▸ b.1.2)]
    · exact Function.extend_apply' _ _ _ hb
  have w₀ : ∀ x, (link₀.toFun x).1.2 ∈ Ioo (0 : I) 1 ∧ (link₀.toFun x).2 ∈ Ioo (0 : I) 1 := modelLink_interior _ _ _ _
  have w₁ : ∀ x, (link₁.toFun x).1.2 ∈ Ioo (0 : I) 1 ∧ (link₁.toFun x).2 ∈ Ioo (0 : I) 1 := modelLink_interior _ _ _ _
  obtain ⟨L, L', hL, l1, -, l1', -⟩ := twistModel.glue
    (SurgeryMap.of_homeomorph (.empty (Fin 0) _) (.empty (Fin 0) _) (Homeomorph.refl ((Oᶜ : Set S) × I))) c₁ c₂ c₁ c₂ cov cov
    (dis _ fun x => (w₀ x).1) (fun x => isEmptyElim x.1) (dis _ fun x => (w₁ x).1) (fun x => isEmptyElim x.1)
    (F := F) (fun a _ => F₁ a) (fun b _ => F₂ b) (by
      rintro ⟨⟨z, s⟩, t⟩ - b - hab
      have h1 : A (z * u (s, t), s) = b.1 := congrArg Prod.fst hab
      have h2 := hO _ _ (h1 ▸ b.1.2)
      rw [← show p₁ (twistMap ((z, s), t)) = p₂ b from hab]
      simp only [twistMap, u_side (p := (s, t)) h2, mul_one])
  refine ⟨L, L', F, hL, ?_, ?_, fun x => ?_, fun x => ?_⟩
  · rintro ⟨i | i, x⟩
    · rw [l1]; exact (w₀ _).2
    · exact isEmptyElim i
  · rintro ⟨i | i, x⟩
    · rw [l1']; exact (w₁ _).2
    · exact isEmptyElim i
  · rcases cov (x, 0) with ⟨⟨⟨z, s⟩, t⟩, ha⟩ | ⟨b, hb⟩
    · obtain rfl : t = 0 := congrArg Prod.snd ha
      rw [← ha, F₁]; simp only [twistMap, u_bot, mul_one]
    · rw [← hb, F₂]
  · by_cases hx : ∃ y, A y = x
    · obtain ⟨⟨z, s⟩, rfl⟩ := hx
      rw [hτ]
      refine (F₁ ((z, s), 1)).trans ?_
      simp only [twistMap, u_top]; rfl
    · rw [hτ' x fun y hy => hx ⟨y, hy⟩]
      exact Function.extend_apply' _ _ _ fun ⟨a, ha⟩ => hx ⟨a.1, congrArg Prod.fst ha⟩

/-- The lower half of the collar. -/
noncomputable def lo (t : I) : I := ⟨t / 2, by have := t.2.1; have := t.2.2; constructor <;> linarith⟩

/-- The upper half of the collar. -/
noncomputable def hi (t : I) : I := ⟨(1 + t) / 2, by have := t.2.1; have := t.2.2; constructor <;> linarith⟩

theorem lo_injective : Function.Injective lo := fun s t h => Subtype.ext (by
  have := congrArg Subtype.val h; simp only [lo] at this; linarith)

theorem hi_injective : Function.Injective hi := fun s t h => Subtype.ext (by
  have := congrArg Subtype.val h; simp only [hi] at this; linarith)

theorem continuous_lo : Continuous lo := by unfold lo; fun_prop
theorem continuous_hi : Continuous hi := by unfold hi; fun_prop

theorem lo_zero : lo 0 = 0 := Subtype.ext (by simp [lo])
theorem hi_one : hi 1 = 1 := Subtype.ext (by simp only [hi, Set.Icc.coe_one]; norm_num)
theorem lo_one : lo 1 = hi 0 := Subtype.ext (by simp [lo, hi])

theorem lo_eq_hi {s t : I} (h : lo s = hi t) : s = 1 ∧ t = 0 := by
  have h1 := congrArg Subtype.val h
  simp only [lo, hi] at h1
  have := s.2.2; have := t.2.1
  exact ⟨Subtype.ext (by simp only [Set.Icc.coe_one]; linarith), Subtype.ext (by simp only [Set.Icc.coe_zero]; linarith)⟩

theorem lo_or_hi (t : I) : (∃ s, lo s = t) ∨ ∃ s, hi s = t := by
  have h0 := t.2.1; have h1 := t.2.2
  rcases le_total (t : ℝ) (1 / 2) with h | h
  · exact Or.inl ⟨⟨2 * t, by constructor <;> linarith⟩, Subtype.ext (by simp only [lo]; ring)⟩
  · exact Or.inr ⟨⟨2 * t - 1, by constructor <;> linarith⟩, Subtype.ext (by simp only [hi]; ring)⟩

theorem lo_mem {t : I} (h : t ∈ Ioo (0 : I) 1) : lo t ∈ Ioo (0 : I) 1 := by
  have h0 : (0 : ℝ) < t := h.1; have h1 : (t : ℝ) < 1 := h.2
  exact ⟨show (0 : ℝ) < t / 2 by linarith, show (t : ℝ) / 2 < 1 by linarith⟩

theorem hi_mem {t : I} (h : t ∈ Ioo (0 : I) 1) : hi t ∈ Ioo (0 : I) 1 := by
  have h0 : (0 : ℝ) < t := h.1; have h1 : (t : ℝ) < 1 := h.2
  exact ⟨show (0 : ℝ) < (1 + t) / 2 by linarith, show (1 + (t : ℝ)) / 2 < 1 by linarith⟩

/-- **Two surgeries in the collar are put on top of each other.** -/
theorem CollarSurgery.trans [CompactSpace S] [T2Space S] {ι κ : Type*} [TopologicalSpace ι] [TopologicalSpace κ] {τ τ' : S ≃ₜ S}
    (h : CollarSurgery ι τ) (h' : CollarSurgery κ τ') : CollarSurgery (ι ⊕ κ) (τ'.trans τ) := by
  obtain ⟨L₁, L₁', f₁, h₁, a1, a2, a3, a4⟩ := h
  obtain ⟨L₂, L₂', f₂, h₂, b1, b2, b3, b4⟩ := h'
  let p₁ : S × I → S × I := Prod.map id lo
  let p₂ : S × I → S × I := Prod.map id hi
  let p₂' : S × I → S × I := Prod.map τ hi
  have i₁ : Function.Injective p₁ := Function.injective_id.prodMap lo_injective
  have i₂ : Function.Injective p₂ := Function.injective_id.prodMap hi_injective
  have c₁ : Topology.IsClosedEmbedding p₁ := (continuous_id.prodMap continuous_lo).isClosedEmbedding i₁
  have c₂ : Topology.IsClosedEmbedding p₂ := (continuous_id.prodMap continuous_hi).isClosedEmbedding i₂
  have c₂' : Topology.IsClosedEmbedding p₂' :=
    (τ.continuous.prodMap continuous_hi).isClosedEmbedding (τ.injective.prodMap hi_injective)
  have cov : ∀ x, (∃ a, p₁ a = x) ∨ ∃ b, p₂ b = x := by
    rintro ⟨x, t⟩
    rcases lo_or_hi t with ⟨s, rfl⟩ | ⟨s, rfl⟩
    exacts [Or.inl ⟨(x, s), rfl⟩, Or.inr ⟨(x, s), rfl⟩]
  have cov' : ∀ x, (∃ a, p₁ a = x) ∨ ∃ b, p₂' b = x := by
    rintro ⟨x, t⟩
    rcases lo_or_hi t with ⟨s, rfl⟩ | ⟨s, rfl⟩
    exacts [Or.inl ⟨(x, s), rfl⟩, Or.inr ⟨(τ.symm x, s), by simp [p₂']⟩]
  have e1 : ∀ x, (x, (1 : I)) ∈ L₁.ext := fun x => L₁.mem_ext_of_forall_ne fun y hy => by
    have := (a1 y).2; rw [hy] at this; exact lt_irrefl _ this
  have e0 : ∀ x, (x, (0 : I)) ∈ L₂.ext := fun x => L₂.mem_ext_of_forall_ne fun y hy => by
    have := (b1 y).1; rw [hy] at this; exact lt_irrefl _ this
  let F : S × I → S × I := Function.extend p₁ (p₁ ∘ f₁) (Function.extend p₂ (p₂' ∘ f₂) id)
  have F₁ : ∀ a, F (p₁ a) = p₁ (f₁ a) := fun a => i₁.extend_apply _ _ a
  have F₂ : ∀ b, F (p₂ b) = p₂' (f₂ b) := by
    rintro ⟨x, t⟩
    by_cases hb : ∃ a, p₁ a = p₂ (x, t)
    · obtain ⟨⟨y, s⟩, ha⟩ := hb
      obtain rfl : y = x := congrArg Prod.fst ha
      obtain ⟨rfl, rfl⟩ := lo_eq_hi (show lo s = hi t from congrArg Prod.snd ha)
      rw [← ha, F₁, a4, b3]
      exact Prod.ext rfl lo_one
    · exact (Function.extend_apply' _ _ _ hb).trans (i₂.extend_apply _ _ _)
  obtain ⟨L, L', hL, l1, l2, l1', l2'⟩ := h₁.glue h₂ c₁ c₂ c₁ c₂' cov cov'
    (fun x b hb => (a1 x).2.ne (lo_eq_hi (congrArg Prod.snd hb)).1)
    (fun x a ha => (b1 x).1.ne' (lo_eq_hi (congrArg Prod.snd ha.symm)).2)
    (fun x b hb => (a2 x).2.ne (lo_eq_hi (congrArg Prod.snd hb)).1)
    (fun x a ha => (b2 x).1.ne' (lo_eq_hi (congrArg Prod.snd ha.symm)).2)
    (F := F) (fun a _ => F₁ a) (fun b _ => F₂ b) (by
      intro a ha b hb hab
      obtain ⟨h1, h2⟩ := lo_eq_hi (congrArg Prod.snd hab)
      have h3 : (f₁ a).1 = τ (f₂ b).1 := congrArg Prod.fst hab
      have h4 : a = ((f₂ b).1, 1) := h₁.bij.injOn ha (e1 _) (by rw [a4, ← h3, ← h1])
      have h5 : b = ((f₂ b).1, 0) := h₂.bij.injOn hb (e0 _) (by rw [b3, ← h2])
      rw [h4, congrArg p₂ h5]
      exact Prod.ext rfl lo_one)
  refine ⟨L, L', F, hL, ?_, ?_, fun x => ?_, fun x => ?_⟩
  · rintro ⟨i | i, x⟩
    · rw [l1]; exact lo_mem (a1 _)
    · rw [l2]; exact hi_mem (b1 _)
  · rintro ⟨i | i, x⟩
    · rw [l1']; exact lo_mem (a2 _)
    · rw [l2']; exact hi_mem (b2 _)
  · have h1 : p₁ (x, 0) = (x, 0) := Prod.ext rfl lo_zero
    rw [← h1, F₁, a3, h1]
  · have h1 : p₂ (x, 1) = (x, 1) := Prod.ext rfl hi_one
    rw [← h1, F₂, b4]
    exact Prod.ext rfl hi_one

/-- **The inverse surgery.** -/
theorem CollarSurgery.symm [CompactSpace S] [T2Space S] {ι : Type*} [TopologicalSpace ι] {τ : S ≃ₜ S}
    (h : CollarSurgery ι τ) : CollarSurgery ι τ.symm := by
  obtain ⟨L, L', f, h, a1, a2, a3, a4⟩ := h
  rcases isEmpty_or_nonempty S with hS | hS
  · exact ⟨L', L, id, ⟨continuousOn_id, ⟨fun x => isEmptyElim x.1, fun x => isEmptyElim x.1, fun x => isEmptyElim x.1⟩,
      fun i z w => isEmptyElim (L.toFun (i, z, rim w)).1⟩, a2, a1, fun x => isEmptyElim x, fun x => isEmptyElim x⟩
  · obtain ⟨g, hg, hgf⟩ := h.exists_symm
    refine ⟨L', L, g, hg, a2, a1, fun x => ?_, fun x => ?_⟩
    · have := hgf (x, 0) (L.mem_ext_of_forall_ne fun y hy => by
        have := (a1 y).1; rw [hy] at this; exact lt_irrefl _ this)
      rwa [a3] at this
    · have := hgf (τ.symm x, 1) (L.mem_ext_of_forall_ne fun y hy => by
        have := (a1 y).2; rw [hy] at this; exact lt_irrefl _ this)
      rwa [a4, τ.apply_symm_apply] at this

/-- **Products of twists**: the homeomorphisms generated by the Dehn twists and by the homeomorphisms that are isotopic to
the identity. -/
inductive IsTwistProduct : (S ≃ₜ S) → Prop
  | twist {τ : S ≃ₜ S} : IsDehnTwist τ → IsTwistProduct τ
  | isotopic {τ : S ≃ₜ S} : IsIsotopicToId τ → IsTwistProduct τ
  | trans {τ τ' : S ≃ₜ S} : IsTwistProduct τ → IsTwistProduct τ' → IsTwistProduct (τ.trans τ')
  | symm {τ : S ≃ₜ S} : IsTwistProduct τ → IsTwistProduct τ.symm

/-- **Every product of twists is put into the collar by a surgery on a framed link.** -/
theorem exists_collarSurgery [CompactSpace S] [T2Space S] {τ : S ≃ₜ S} (h : IsTwistProduct τ) :
    ∃ n, CollarSurgery (Fin n) τ := by
  induction h with
  | twist h =>
    exact ⟨1, h.collarSurgery.reindex
      { (finSumFinEquiv (m := 1) (n := 0)).symm.trans ((Equiv.equivPUnit (Fin 1)).sumCongr (Equiv.refl _)) with }⟩
  | isotopic h => exact ⟨0, h.collarSurgery⟩
  | trans _ _ h h' =>
    obtain ⟨m, h⟩ := h
    obtain ⟨n, h'⟩ := h'
    exact ⟨n + m, (h'.trans h).reindex { finSumFinEquiv.symm with }⟩
  | symm _ h =>
    obtain ⟨n, h⟩ := h
    exact ⟨n, h.symm⟩

end QOU.Core.DehnSurgery
