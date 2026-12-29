import QOU.PreTranscription.T0EventMultisetPresheaf
import QOU.PreTranscription.T0CentreWeights
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.Algebra.BigOperators.Group.Multiset.Basic

/-!
# Non-commuting events: gluing fails for histories, but scalars cannot see it

Owner 2026-12-13: "lean prove and keep pushing to close gaps". This continues
`T0EventMultisetPresheaf`, where commuting events give QU axiom (4) for free.

**Histories do not glue.** With no commutations at all (the free monoid, i.e. the trace monoid
with empty independence; Diekert–Métivier 1997, §2), restricting a word to a set of events
(keeping those letters) is a presheaf, and restriction respects concatenation. It is not a
sheaf: for a cover `a, b`, a section over `a ∪ b` is determined by its restrictions to `a` and
`b` exactly when `a ⊆ b` or `b ⊆ a` (`wordUniqueGlue_iff`). With `x ∈ a \ b`, `y ∈ b \ a`,
the words `xy` and `yx` restrict to the same pair. A glue always exists (`glue_exists`, a
shuffle), so only uniqueness fails. In a general trace monoid the two words stay
distinct whenever `x, y` are dependent; by the Projection Lemma (Diekert–Métivier Prop. 2.1)
uniqueness reduces to each clique of the dependence graph, which is cited here, not proved.

**Scalars do not see order.** `End(𝟙)` of any monoidal category is commutative (Eckmann–Hilton,
`T0CentreWeights.endUnit_comm`). So any realisation of events as scalars sends a word and every
rearrangement of it to the same scalar (`scalar_prod_perm`), and factors through multisets
(`scalarRealise_coe`). The two glues `xy`, `yx` have one scalar (`scalar_glues_agree`). For the
vacuum presheaf of axiom (4), which takes values in `End(𝟙)`, the commuting case of
`T0EventMultisetPresheaf` is therefore the general case: the failure of gluing lives in `End(X)`
for `X ≠ 𝟙` (open diagrams), not in the vacuum.

Sorry-free.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0TraceGluing

open QOU.PreTranscription.T0PrefixCausalSite
open CategoryTheory MonoidalCategory

-- Membership in each stage is decided by a hypothesis, not by classical logic.

universe u v w

variable {E : Type u} [∀ (a : Set E) (x : E), Decidable (x ∈ a)]

/-- Words (histories) all of whose events lie in `a`. -/
def Words (a : Set E) : Type u := {l : List E // ∀ x ∈ l, x ∈ a}

/-- Keep the events in `a`. -/
noncomputable def keep (a : Set E) (l : List E) : List E := l.filter (fun x => decide (x ∈ a))

theorem keep_mem (a : Set E) (l : List E) : ∀ x ∈ keep a l, x ∈ a := by
  intro x hx
  simpa using (List.mem_filter.mp hx).2

theorem keep_self {a : Set E} {l : List E} (hl : ∀ x ∈ l, x ∈ a) : keep a l = l :=
  List.filter_eq_self.mpr (fun x hx => by simpa using hl x hx)

theorem keep_keep {a b : Set E} (h : a ≤ b) (l : List E) : keep a (keep b l) = keep a l := by
  unfold keep
  rw [List.filter_filter]
  congr 1
  funext x
  by_cases hx : x ∈ a
  · simp [hx, h hx]
  · simp [hx]

/-- Restriction respects concatenation (it is a monoid map on words). -/
theorem keep_append (a : Set E) (l m : List E) : keep a (l ++ m) = keep a l ++ keep a m :=
  List.filter_append ..

/-- The presheaf of histories under deletion of events. -/
noncomputable def wordPresheaf : PrefixPresheaf.{u, u} (Set E) where
  obj a := Words a
  res {a _} _ l := ⟨keep a l.1, keep_mem a l.1⟩
  res_refl l := Subtype.ext (keep_self l.2)
  res_res hab _ l := Subtype.ext (keep_keep hab l.1)

/-- Uniqueness of gluing along the cover `a, b` of `a ⊔ b`. -/
def WordUniqueGlue (a b : Set E) : Prop :=
  ∀ y y' : Words (a ⊔ b), keep a y.1 = keep a y'.1 → keep b y.1 = keep b y'.1 → y = y'

/-- **Histories glue uniquely along `a, b` iff one piece contains the other.** -/
theorem wordUniqueGlue_iff (a b : Set E) : WordUniqueGlue a b ↔ a ≤ b ∨ b ≤ a := by
  constructor
  · intro h
    by_contra hne
    push_neg at hne
    obtain ⟨⟨x, hxa, hxb⟩, ⟨y, hyb, hya⟩⟩ :=
      And.intro (Set.not_subset.mp hne.1) (Set.not_subset.mp hne.2)
    have hxy : x ≠ y := fun e => hxb (e ▸ hyb)
    let p : Words (a ⊔ b) := ⟨[x, y], by simp [Set.mem_union, hxa, hyb]⟩
    let p' : Words (a ⊔ b) := ⟨[y, x], by simp [Set.mem_union, hxa, hyb]⟩
    have h1 : keep a p.1 = keep a p'.1 := by simp [p, p', keep, hxa, hya]
    have h2 : keep b p.1 = keep b p'.1 := by simp [p, p', keep, hxb, hyb]
    have := congrArg (fun z : Words (a ⊔ b) => z.1) (h p p' h1 h2)
    simp [p, p'] at this
    exact hxy this.1
  · rintro (hab | hba) y y' _ hb
    · have e : ∀ z : Words (a ⊔ b), keep b z.1 = z.1 := fun z =>
        keep_self fun x hx => (z.2 x hx).elim (fun h => hab h) id
      exact Subtype.ext (by rw [← e y, ← e y', hb])
    · rename_i ha
      have e : ∀ z : Words (a ⊔ b), keep a z.1 = z.1 := fun z =>
        keep_self fun x hx => (z.2 x hx).elim id (fun h => hba h)
      exact Subtype.ext (by rw [← e y, ← e y', ha])

/-- **Histories are not a sheaf for finite joins** once two distinct events exist. -/
theorem wordPresheaf_not_binaryGluing (x y : E) (hxy : x ≠ y) :
    ¬ (wordPresheaf (E := E)).BinaryGluing := by
  intro hG
  have hu : WordUniqueGlue ({x} : Set E) {y} := by
    intro p p' ha hb
    have hc : keep ({x} ⊓ {y} : Set E) (keep {x} p.1) =
        keep ({x} ⊓ {y} : Set E) (keep {y} p.1) := by
      rw [keep_keep inf_le_left, keep_keep inf_le_right]
    obtain ⟨g, _, hg⟩ := hG {x} {y} ({x} ⊔ {y}) rfl ⟨keep {x} p.1, keep_mem _ _⟩
      ⟨keep {y} p.1, keep_mem _ _⟩ (Subtype.ext hc)
    have e1 := hg p ⟨Subtype.ext rfl, Subtype.ext rfl⟩
    have e2 := hg p' ⟨Subtype.ext ha.symm, Subtype.ext hb.symm⟩
    exact e1.trans e2.symm
  rcases (wordUniqueGlue_iff _ _).mp hu with h | h
  · exact hxy (h rfl)
  · exact hxy (h rfl).symm

theorem keep_cons_mem {a : Set E} {x : E} (hx : x ∈ a) (l : List E) :
    keep a (x :: l) = x :: keep a l := by
  simp [keep, hx]

theorem keep_cons_not_mem {a : Set E} {x : E} (hx : x ∉ a) (l : List E) :
    keep a (x :: l) = keep a l := by
  simp [keep, hx]

/-- If every event of `l` lies in `b`, keeping `a` is keeping `a ⊓ b`. -/
theorem keep_inf_of_subset {a b : Set E} {l : List E} (hl : ∀ x ∈ l, x ∈ b) :
    keep (a ⊓ b) l = keep a l := by
  unfold keep
  apply List.filter_congr
  intro x hx
  have := hl x hx
  by_cases hxa : x ∈ a <;> simp [hxa, this]

/-- **Histories always have a glue.** If `l₁` (events in `a`) and `l₂` (events in `b`) agree on
`a ⊓ b`, some history over `a ⊔ b` restricts to both. (A shuffle of the two words.) -/
theorem glue_exists {a b : Set E} : ∀ (l₁ l₂ : List E), (∀ x ∈ l₁, x ∈ a) →
    (∀ x ∈ l₂, x ∈ b) → keep (a ⊓ b) l₁ = keep (a ⊓ b) l₂ →
    ∃ l : List E, (∀ x ∈ l, x ∈ a ⊔ b) ∧ keep a l = l₁ ∧ keep b l = l₂ := by
  intro l₁
  induction l₁ with
  | nil =>
    intro l₂ _ h₂ hc
    refine ⟨l₂, fun x hx => Or.inr (h₂ x hx), ?_, keep_self h₂⟩
    rw [← keep_inf_of_subset h₂, ← hc]
    simp [keep]
  | cons x t₁ ih =>
    intro l₂
    induction l₂ with
    | nil =>
      intro h₁ _ hc
      refine ⟨x :: t₁, fun z hz => Or.inl (h₁ z hz), keep_self h₁, ?_⟩
      have e : keep (b ⊓ a) (x :: t₁) = keep b (x :: t₁) := keep_inf_of_subset h₁
      rw [← e, inf_comm, hc]
      simp [keep]
    | cons y t₂ ih₂ =>
      intro h₁ h₂ hc
      have hxa : x ∈ a := h₁ x (by simp)
      have hyb : y ∈ b := h₂ y (by simp)
      by_cases hxb : x ∈ b
      · by_cases hya : y ∈ a
        · have hxab : x ∈ a ⊓ b := ⟨hxa, hxb⟩
          have hyab : y ∈ a ⊓ b := ⟨hya, hyb⟩
          rw [keep_cons_mem hxab, keep_cons_mem hyab] at hc
          obtain ⟨rfl, hc'⟩ := List.cons.inj hc
          obtain ⟨l, hl, hla, hlb⟩ := ih t₂ (fun z hz => h₁ z (by simp [hz]))
            (fun z hz => h₂ z (by simp [hz])) hc'
          refine ⟨x :: l, ?_, ?_, ?_⟩
          · intro z hz
            rcases List.mem_cons.mp hz with rfl | hz
            · exact Or.inl hxa
            · exact hl z hz
          · rw [keep_cons_mem hxa, hla]
          · rw [keep_cons_mem hxb, hlb]
        · have hyab : y ∉ a ⊓ b := fun h => hya h.1
          rw [keep_cons_not_mem hyab] at hc
          obtain ⟨l, hl, hla, hlb⟩ := ih₂ h₁ (fun z hz => h₂ z (by simp [hz])) hc
          refine ⟨y :: l, ?_, ?_, ?_⟩
          · intro z hz
            rcases List.mem_cons.mp hz with rfl | hz
            · exact Or.inr hyb
            · exact hl z hz
          · rw [keep_cons_not_mem hya, hla]
          · rw [keep_cons_mem hyb, hlb]
      · have hxab : x ∉ a ⊓ b := fun h => hxb h.2
        rw [keep_cons_not_mem hxab] at hc
        obtain ⟨l, hl, hla, hlb⟩ := ih (y :: t₂) (fun z hz => h₁ z (by simp [hz])) h₂ hc
        refine ⟨x :: l, ?_, ?_, ?_⟩
        · intro z hz
          rcases List.mem_cons.mp hz with rfl | hz
          · exact Or.inl hxa
          · exact hl z hz
        · rw [keep_cons_mem hxa, hla]
        · rw [keep_cons_not_mem hxb, hlb]

/-- Histories satisfy the existence half of binary gluing; only uniqueness fails. -/
theorem wordPresheaf_glue_exists (a b : Set E) (xa : Words a) (xb : Words b)
    (h : keep (a ⊓ b) xa.1 = keep (a ⊓ b) xb.1) :
    ∃ y : Words (a ⊔ b), keep a y.1 = xa.1 ∧ keep b y.1 = xb.1 := by
  obtain ⟨l, hl, hla, hlb⟩ := glue_exists xa.1 xb.1 xa.2 xb.2 h
  exact ⟨⟨l, hl⟩, hla, hlb⟩

/-! ### Scalars cannot see the order of events -/

section Scalars

variable {C : Type w} [Category.{v} C] [MonoidalCategory C]

/-- `End(𝟙)` is a commutative monoid (Eckmann–Hilton). -/
instance endUnitCommMonoid : CommMonoid (End (𝟙_ C)) :=
  { (inferInstance : Monoid (End (𝟙_ C))) with
    mul_comm := fun s t => End.ext (by
      simp only [End.mul_asHom]
      exact QOU.PreTranscription.T0CentreWeights.endUnit_comm t.asHom s.asHom) }

omit [(a : Set E) → (x : E) → Decidable (x ∈ a)] in
/-- **A word and any rearrangement of it give the same scalar.** -/
theorem scalar_prod_perm (ev : E → End (𝟙_ C)) {l₁ l₂ : List E} (h : l₁.Perm l₂) :
    (l₁.map ev).prod = (l₂.map ev).prod :=
  (h.map ev).prod_eq

/-- The scalar realisation factors through multisets of events. -/
noncomputable def scalarRealise (ev : E → End (𝟙_ C)) (m : Multiset E) : End (𝟙_ C) :=
  (m.map ev).prod

omit [(a : Set E) → (x : E) → Decidable (x ∈ a)] in
theorem scalarRealise_coe (ev : E → End (𝟙_ C)) (l : List E) :
    scalarRealise ev (l : Multiset E) = (l.map ev).prod := by
  simp [scalarRealise]

omit [(a : Set E) → (x : E) → Decidable (x ∈ a)] in
/-- **The two glues `xy` and `yx` have the same scalar**, so the non-uniqueness of
`wordUniqueGlue_iff` is invisible in the vacuum. -/
theorem scalar_glues_agree (ev : E → End (𝟙_ C)) (x y : E) :
    ([x, y].map ev).prod = ([y, x].map ev).prod :=
  scalar_prod_perm ev (List.Perm.swap y x [])

end Scalars

end QOU.PreTranscription.T0TraceGluing
