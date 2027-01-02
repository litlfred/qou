import MathlibExt.SurrealNumbers.Cut

/-!
# Gonshor's sign expansions

A sign expansion of length `o` is a sequence of signs `s β`, `β < o`, for an arbitrary ordinal `o`.
Its value is defined by recursion: `value s α` is the cut of the earlier values `value s β`,
`β < α`, those with `s β = true` on the left and those with `s β = false` on the right.

* `birthday_value`: the value of an expansion of length `o` is born on day `o`;
* `exists_value_eq`: every surreal number is the value of an expansion, of length its birthday;
* `value_inj`: the expansion is unique;
* `signExpansionEquiv`: the surreal numbers are the same thing as pairs of an ordinal `o` and a
  sequence of signs of length `o`;
* `value_lt_iff`: the order is the lexicographic order, a missing sign lying between `-` and `+`.

-- Ref: [gonshor1986] Theorems 2.1 to 2.3; [conway1976] Ch. 3.
-/

set_option autoImplicit false

open Ordinal

universe u

namespace MathlibExt.SurrealNumbers

/-- The ordinal of an element of `α.ToType`. -/
noncomputable def ix {α : Ordinal.{u}} (i : α.ToType) : Ordinal.{u} :=
  typein (α := α.ToType) (· < ·) i

theorem ix_lt {α : Ordinal.{u}} (i : α.ToType) : ix i < α := typein_lt_self i

theorem exists_ix {α : Ordinal.{u}} (β : Ordinal.{u}) (h : β < α) : ∃ i : α.ToType, ix i = β :=
  typein_surj (α := α.ToType) (· < ·) (by rwa [type_toType])

/-- The element of `α.ToType` with a given ordinal. -/
noncomputable def mkIx {α : Ordinal.{u}} (β : Ordinal.{u}) (h : β < α) : α.ToType :=
  (exists_ix β h).choose

@[simp] theorem ix_mkIx {α : Ordinal.{u}} (β : Ordinal.{u}) (h : β < α) : ix (mkIx β h) = β :=
  (exists_ix β h).choose_spec

/-- Cuts of families indexed by the ordinals below `α`. -/
theorem exists_isCut_Iio (α : Ordinal.{u}) (v : Ordinal.{u} → Surreal.{u})
    (P Q : Ordinal.{u} → Prop) (h : ∀ β < α, ∀ γ < α, P β → Q γ → v β < v γ) :
    ∃ x : Surreal.{u}, IsCut x
      (fun i : {i : α.ToType // P (ix i)} => v (ix i.1))
      (fun i : {i : α.ToType // Q (ix i)} => v (ix i.1)) :=
  exists_isCut _ _ fun i j => h _ (ix_lt i.1) _ (ix_lt j.1) i.2 j.2

/-- A number which is the cut of `L` and `R`, if there is one. -/
theorem exists_cut_or {ι κ : Type u} (L : ι → Surreal.{u}) (R : κ → Surreal.{u}) :
    ∃ x : Surreal.{u}, ∀ y : Surreal.{u}, IsCut y L R → IsCut x L R := by
  by_cases h : ∃ y : Surreal.{u}, IsCut y L R
  · exact ⟨h.choose, fun _ _ => h.choose_spec⟩
  · exact ⟨0, fun y hy => absurd ⟨y, hy⟩ h⟩

/-- `value s α` is the value of the first `α` signs of `s`. -/
noncomputable def value (s : Ordinal.{u} → Bool) (α : Ordinal.{u}) : Surreal.{u} :=
  (exists_cut_or (fun i : {i : α.ToType // s (ix i) = true} => value s (ix i.1))
    (fun i : {i : α.ToType // s (ix i) = false} => value s (ix i.1))).choose
termination_by α
decreasing_by all_goals exact ix_lt _

variable {s t : Ordinal.{u} → Bool} {α β o : Ordinal.{u}}

theorem isCut_value (s : Ordinal.{u} → Bool) (α : Ordinal.{u}) : IsCut (value s α)
    (fun i : {i : α.ToType // s (ix i) = true} => value s (ix i.1))
    (fun i : {i : α.ToType // s (ix i) = false} => value s (ix i.1)) := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    have left : ∀ γ < α, ∀ β < γ, s β = true → value s β < value s γ := fun γ hγ β hβ hs => by
      have := (ih γ hγ).left_lt ⟨mkIx β hβ, by simpa using hs⟩
      simpa using this
    have right : ∀ γ < α, ∀ β < γ, s β = false → value s γ < value s β := fun γ hγ β hβ hs => by
      have := (ih γ hγ).lt_right ⟨mkIx β hβ, by simpa using hs⟩
      simpa using this
    have h := exists_isCut_Iio α (value s) (s · = true) (s · = false) fun β hβ γ hγ hs hs' => by
      rcases lt_trichotomy β γ with hlt | rfl | hlt
      · exact left γ hγ β hlt hs
      · simp [hs] at hs'
      · exact right β hβ γ hlt hs'
    conv => arg 1; rw [value]
    obtain ⟨y, hy⟩ := h
    exact (exists_cut_or _ _).choose_spec y hy

/-- A `+` at place `β` puts the later values above `value s β`. -/
theorem value_lt_of_true (h : β < α) (hs : s β = true) : value s β < value s α := by
  have := (isCut_value s α).left_lt ⟨mkIx β h, by simpa using hs⟩
  simpa using this

/-- A `-` at place `β` puts the later values below `value s β`. -/
theorem value_lt_of_false (h : β < α) (hs : s β = false) : value s α < value s β := by
  have := (isCut_value s α).lt_right ⟨mkIx β h, by simpa using hs⟩
  simpa using this

theorem value_ne (h : β < α) : value s α ≠ value s β := by
  cases hs : s β
  · exact (value_lt_of_false h hs).ne
  · exact (value_lt_of_true h hs).ne'

/-- A number on the right side of all earlier values is not older than `value s α`. -/
theorem birthday_value_lt_of_ne {z : Surreal.{u}} (h₁ : ∀ β < α, s β = true → value s β < z)
    (h₂ : ∀ β < α, s β = false → z < value s β) (hne : z ≠ value s α) :
    birthday (value s α) < birthday z :=
  (isCut_value s α).birthday_lt_of_ne (fun i => h₁ _ (ix_lt i.1) i.2)
    (fun i => h₂ _ (ix_lt i.1) i.2) hne

/-- **The value of a sign expansion of length `α` is born on day `α`.** -/
theorem birthday_value (s : Ordinal.{u} → Bool) (α : Ordinal.{u}) : birthday (value s α) = α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    refine ((isCut_value s α).birthday_le_of_lt (fun i => ?_) fun i => ?_).antisymm
      (not_lt.1 fun hlt => ?_)
    · rw [ih _ (ix_lt i.1)]; exact ix_lt i.1
    · rw [ih _ (ix_lt i.1)]; exact ix_lt i.1
    · have := birthday_value_lt_of_ne (s := s) (α := birthday (value s α)) (z := value s α)
        (fun β hβ hs => value_lt_of_true (hβ.trans hlt) hs)
        (fun β hβ hs => value_lt_of_false (hβ.trans hlt) hs) (value_ne hlt)
      rw [ih _ hlt] at this
      exact lt_irrefl _ this

/-- The value depends only on the signs before it. -/
theorem value_congr (h : ∀ β < α, s β = t β) : value s α = value t α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    have e : ∀ β < α, value s β = value t β := fun β hβ => ih β hβ fun γ hγ => h γ (hγ.trans hβ)
    refine (isCut_value s α).eq_of (isCut_value t α) (fun i => ?_) (fun i => ?_) (fun i => ?_)
      fun i => ?_ <;> have hi := ix_lt i.1
    · rw [e _ hi]; exact value_lt_of_true hi (by rw [← h _ hi]; exact i.2)
    · rw [e _ hi]; exact value_lt_of_false hi (by rw [← h _ hi]; exact i.2)
    · rw [← e _ hi]; exact value_lt_of_true hi (by rw [h _ hi]; exact i.2)
    · rw [← e _ hi]; exact value_lt_of_false hi (by rw [h _ hi]; exact i.2)

/-- **The sign expansion of a number is unique.** -/
theorem value_inj (h : value s o = value t o) : ∀ β < o, s β = t β := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro hβ
    have e : value s β = value t β := value_congr fun γ hγ => ih γ hγ (hγ.trans hβ)
    cases hs : s β <;> cases ht : t β
    · rfl
    · exact absurd h (((value_lt_of_false hβ hs).trans_eq e).trans (value_lt_of_true hβ ht)).ne
    · exact absurd h (((value_lt_of_false hβ ht).trans_eq e.symm).trans
        (value_lt_of_true hβ hs)).ne'
    · rfl

/-- The numbers which approach `x`: each is the cut of the earlier ones, on the sides on which they
lie of `x`. -/
noncomputable def approx (x : Surreal.{u}) (α : Ordinal.{u}) : Surreal.{u} :=
  (exists_cut_or (fun i : {i : α.ToType // approx x (ix i) < x} => approx x (ix i.1))
    (fun i : {i : α.ToType // x < approx x (ix i)} => approx x (ix i.1))).choose
termination_by α
decreasing_by all_goals exact ix_lt _

theorem isCut_approx (x : Surreal.{u}) (α : Ordinal.{u}) : IsCut (approx x α)
    (fun i : {i : α.ToType // approx x (ix i) < x} => approx x (ix i.1))
    (fun i : {i : α.ToType // x < approx x (ix i)} =>
      approx x (ix i.1)) := by
  have h := exists_isCut_Iio α (approx x) (approx x · < x) (x < approx x ·)
    fun β _ γ _ h h' => h.trans h'
  conv => arg 1; rw [approx]
  obtain ⟨y, hy⟩ := h
  exact (exists_cut_or _ _).choose_spec y hy

/-- **Every surreal number has a sign expansion, whose length is its birthday.** -/
theorem exists_value_eq (x : Surreal.{u}) : ∃ s : Ordinal.{u} → Bool, value s (birthday x) = x := by
  let s : Ordinal.{u} → Bool := fun β => decide (approx x β < x)
  have hb : ∀ α, birthday (approx x α) ≤ α := fun α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      exact (isCut_approx x α).birthday_le_of_lt
        (fun i => (ih _ (ix_lt i.1)).trans_lt (ix_lt i.1))
        (fun i => (ih _ (ix_lt i.1)).trans_lt (ix_lt i.1))
  have hne : ∀ β < birthday x, approx x β ≠ x := fun β hβ h =>
    absurd (hb β) (not_le.2 (by rw [h]; exact hβ))
  have e : ∀ α ≤ birthday x, value s α = approx x α := fun α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      intro hα
      have e' : ∀ β < α, value s β = approx x β := fun β hβ => ih β hβ (hβ.le.trans hα)
      have hc := isCut_approx x α
      have mem₁ : ∀ β < α, approx x β < x → approx x β < approx x α := fun β hβ h => by
        have := hc.left_lt ⟨mkIx β hβ, by simpa using h⟩
        simpa using this
      have mem₂ : ∀ β < α, x < approx x β → approx x α < approx x β := fun β hβ h => by
        have := hc.lt_right ⟨mkIx β hβ, by simpa using h⟩
        simpa using this
      refine (isCut_value s α).eq_of hc (fun i => ?_) (fun i => ?_) (fun i => ?_) fun i => ?_ <;>
        have hi := ix_lt i.1
      · rw [e' _ hi]
        exact mem₁ _ hi (by simpa [s] using i.2)
      · rw [e' _ hi]
        exact mem₂ _ hi (lt_of_le_of_ne (by simpa [s] using i.2) (hne _ (hi.trans_le hα)).symm)
      · rw [← e' _ hi]
        exact value_lt_of_true hi (by simpa [s] using i.2)
      · rw [← e' _ hi]
        exact value_lt_of_false hi (by simpa [s] using i.2.le)
  refine ⟨s, by_contra fun h => ?_⟩
  have := birthday_value_lt_of_ne (s := s) (α := birthday x) (z := x)
    (fun β hβ hs => by rw [e _ hβ.le]; simpa [s] using hs)
    (fun β hβ hs => by
      rw [e _ hβ.le]
      exact lt_of_le_of_ne (by simpa [s] using hs) (hne β hβ).symm) (Ne.symm h)
  rw [birthday_value] at this
  exact lt_irrefl _ this

/-- Extend a sequence of signs of length `o` by `+`. -/
noncomputable def extend (o : Ordinal.{u}) (s : Set.Iio o → Bool) (β : Ordinal.{u}) : Bool :=
  if h : β < o then s ⟨β, h⟩ else true

/-- **Gonshor's theorem: a surreal number is the same thing as an ordinal `o` together with a
sequence of signs of length `o`.** The ordinal is the birthday. -/
noncomputable def signExpansionEquiv :
    (Σ o : Ordinal.{u}, (Set.Iio o → Bool)) ≃ Surreal.{u} :=
  Equiv.ofBijective (fun p => value (extend p.1 p.2) p.1) <| by
    constructor
    · rintro ⟨o, s⟩ ⟨o', s'⟩ h
      have ho : o = o' := by
        have := congrArg birthday h
        simpa only [birthday_value] using this
      subst ho
      have := value_inj h
      congr 1
      funext ⟨β, hβ⟩
      simpa [extend, show β < o from hβ] using this β hβ
    · intro x
      obtain ⟨s, hs⟩ := exists_value_eq x
      refine ⟨⟨birthday x, fun β => s β⟩, ?_⟩
      refine Eq.trans (value_congr fun β hβ => ?_) hs
      simp [extend, hβ]

theorem birthday_signExpansionEquiv (p : Σ o : Ordinal.{u}, (Set.Iio o → Bool)) :
    birthday (signExpansionEquiv p) = p.1 :=
  birthday_value _ _

/-- **The order is lexicographic**: at the first place `β` where the two expansions differ, one of
them has a `+`, or the other has a `-`, or both; an expansion which has ended lies between. -/
theorem value_lt_iff {o' : Ordinal.{u}} : value s o < value t o' ↔
    ∃ β, (∀ γ < β, γ < o ∧ γ < o' ∧ s γ = t γ) ∧
      ((β < o ∧ β < o' ∧ s β = false ∧ t β = true) ∨ (β = o ∧ β < o' ∧ t β = true) ∨
        (β < o ∧ β = o' ∧ s β = false)) := by
  constructor
  · intro h
    -- the first place where the expansions differ or one of them has ended
    have hex : ∃ β, ¬ (β < o ∧ β < o' ∧ s β = t β) := ⟨o, fun h => lt_irrefl _ h.1⟩
    obtain ⟨β, hβ, hmin⟩ := WellFounded.has_min (α := Ordinal.{u}) wellFounded_lt
      {β | ¬ (β < o ∧ β < o' ∧ s β = t β)} hex
    have hlt : ∀ γ < β, γ < o ∧ γ < o' ∧ s γ = t γ := fun γ hγ => by
      by_contra hn; exact hmin γ hn hγ
    have h₁ : β ≤ o := not_lt.1 fun h' => lt_irrefl _ (hlt o h').1
    have h₂ : β ≤ o' := not_lt.1 fun h' => lt_irrefl _ (hlt o' h').2.1
    have e : value s β = value t β := value_congr fun γ hγ => (hlt γ hγ).2.2
    refine ⟨β, hlt, ?_⟩
    rcases h₁.lt_or_eq with h₁ | rfl <;> rcases h₂.lt_or_eq with h₂ | rfl
    · have hne : s β ≠ t β := fun h' => hβ ⟨h₁, h₂, h'⟩
      cases hs : s β <;> cases ht : t β
      · exact absurd (hs.trans ht.symm) hne
      · exact Or.inl ⟨h₁, h₂, rfl, rfl⟩
      · exact absurd h (((value_lt_of_false h₂ ht).trans_eq e.symm).trans
          (value_lt_of_true h₁ hs)).not_gt
      · exact absurd (hs.trans ht.symm) hne
    · cases hs : s β
      · exact Or.inr (Or.inr ⟨h₁, rfl, rfl⟩)
      · exact absurd h (e.symm.trans_lt (value_lt_of_true h₁ hs)).not_gt
    · cases ht : t β
      · exact absurd h ((value_lt_of_false h₂ ht).trans_eq e.symm).not_gt
      · exact Or.inr (Or.inl ⟨rfl, h₂, rfl⟩)
    · exact absurd h e.not_lt
  · rintro ⟨β, hlt, h⟩
    have e : value s β = value t β := value_congr fun γ hγ => (hlt γ hγ).2.2
    rcases h with ⟨h₁, h₂, hs, ht⟩ | ⟨rfl, h₂, ht⟩ | ⟨h₁, rfl, hs⟩
    · exact ((value_lt_of_false h₁ hs).trans_eq e).trans (value_lt_of_true h₂ ht)
    · exact e.trans_lt (value_lt_of_true h₂ ht)
    · exact (value_lt_of_false h₁ hs).trans_eq e

end MathlibExt.SurrealNumbers
