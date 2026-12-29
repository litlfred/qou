/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Refine

set_option autoImplicit false

/-!
# The closed braid of a link

Throw the negatively turning edges of a link one after the other, in any order and with any
compatible fans (`Red`). This ends in a closed braid (`Red.exists`), and **the closed braid is unique
up to Markov equivalence** (`Red.unique`).

The proof is by induction on the number of negatively turning edges. With one such edge this is
`throw_same`. With more, compare two first throws. If they are on the same edge, take a third
throw, on another edge, whose fan avoids both given fans; it exists because fans on one edge never
block another edge (`Throw.leaves`). It commutes with both, so the induction hypothesis applies to
the three links with one bad edge fewer. If they are on different edges, go through a throw of the
second edge that avoids the first fan.

`Cls L L'` says that two links have the same closed braid.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b c p q r z : Fin 3 → ℝ} {l l' l₁ l₂ : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' L₁ L₂ L₃ B B' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- `B` is a closed braid obtained from `L` by throwing negatively turning edges. -/
inductive Red : PolygonalLink ℝ (Fin 3 → ℝ) → PolygonalLink ℝ (Fin 3 → ℝ) → Prop
  | done {L B : PolygonalLink ℝ (Fin 3 → ℝ)} (h : B.IsBraided) (e : L.dedges = B.dedges) : Red L B
  | step {L L₁ B : PolygonalLink ℝ (Fin 3 → ℝ)} {a b : Fin 3 → ℝ}
      {l : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (h : Throw L a b l L₁) (h' : Red L₁ B) : Red L B

/-- The negatively turning edges. -/
def badSet (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  {e | e ∈ L.dedges ∧ turn e.1 e.2 < 0}

lemma bad_finite (L : PolygonalLink ℝ (Fin 3 → ℝ)) : (badSet L).Finite :=
  L.dedges_finite.subset fun _ h => h.1

lemma Throw.noFlat (h : Throw L a b l L') (hL : NoFlat L) : NoFlat L' := by
  intro e he
  rw [h.eq] at he
  exact he.elim (fun h => hL e h.1) fun he => (h.ok.edge_pos e he).ne'

lemma Throw.bad_eq (h : Throw L a b l L') : badSet L' = badSet L \ {(a, b)} := by
  ext e
  simp only [badSet, mem_setOf_eq, h.eq, mem_union, mem_diff, mem_singleton_iff]
  constructor
  · rintro ⟨h1 | h1, h2⟩
    · exact ⟨⟨h1.1, h2⟩, h1.2⟩
    · exact absurd h2 (h.ok.edge_pos e h1).not_gt
  · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨Or.inl ⟨h1, h3⟩, h2⟩

lemma Throw.mem_bad (h : Throw L a b l L') : (a, b) ∈ badSet L := ⟨h.mem, h.bad⟩

lemma Throw.card (h : Throw L a b l L') : (badSet L').ncard + 1 = (badSet L).ncard := by
  rw [h.bad_eq]; exact ncard_diff_singleton_add_one h.mem_bad (bad_finite L)

lemma braided_of_bad (hL : NoFlat L) (h : badSet L = ∅) : L.IsBraided := by
  rw [isBraided_iff]
  intro e he
  exact lt_of_le_of_ne (not_lt.1 fun h' => by
    have : e ∈ badSet L := ⟨he, h'⟩
    rw [h] at this; exact this) (hL e he).symm

lemma bad_of_braided (h : L.IsBraided) : badSet L = ∅ := by
  rw [isBraided_iff] at h
  exact eq_empty_of_forall_notMem fun e he => (h e he.1).not_gt he.2

/-- **Every link can be made a closed braid.** -/
theorem Red.exists (hL : NoFlat L) : ∃ B, Red L B := by
  induction hn : (badSet L).ncard using Nat.strong_induction_on generalizing L with
  | _ n ih =>
    rcases (badSet L).eq_empty_or_nonempty with h | ⟨⟨a, b⟩, h⟩
    · exact ⟨L, Red.done (braided_of_bad hL h) rfl⟩
    · obtain ⟨l, L₁, h1, -⟩ := exists_throw (O := ∅) (W := ∅) (Y := ∅) (Z := ∅) (X := ∅) hL h.1 h.2
        leaves_empty finite_empty finite_empty finite_empty (by simp) finite_empty
      obtain ⟨B, hB⟩ := ih _ (by have := h1.card; omega) (h1.noFlat hL) rfl
      exact ⟨B, Red.step h1 hB⟩

/-- A closed braid reduces only to itself. -/
lemma Red.of_braided (h : Red L B) (hL : L.IsBraided) : Mk L B := by
  cases h with
  | done h e => exact Mk.same hL e
  | step h _ => have := h.mem_bad; rw [bad_of_braided hL] at this; exact this.elim

lemma Red.braided (h : Red L B) : B.IsBraided := by
  induction h with
  | done h _ => exact h
  | step _ _ ih => exact ih

/-- **The closed braid is unique up to Markov equivalence.** -/
theorem Red.unique (hL : NoFlat L) (h : Red L B) (h' : Red L B') : Mk B B' := by
  induction hn : (badSet L).ncard using Nat.strong_induction_on generalizing L B B' with
  | _ n ih =>
    -- two first throws whose fans meet only in the first edge
    have cross : ∀ {a b a' b' l₁ l₂ L₁ L₂ B₁ B₂}, Throw L a b l₁ L₁ → Throw L a' b' l₂ L₂ →
        (a, b) ≠ (a', b') → fanSet a l₁ ∩ fanSet a' l₂ ⊆ segment ℝ a b → Red L₁ B₁ → Red L₂ B₂ →
        Mk B₁ B₂ := by
      intro a b a' b' l₁ l₂ L₁ L₂ B₁ B₂ h₁ h₂ hne hd r₁ r₂
      obtain ⟨M, m₁, m₂⟩ := h₁.comm h₂ hne hd
      have n₁ := h₁.noFlat hL
      have n₂ := h₂.noFlat hL
      obtain ⟨C, hC⟩ := Red.exists (m₁.noFlat n₁)
      have c₁ := h₁.card
      have c₂ := h₂.card
      exact (ih _ (by omega) n₁ r₁ (Red.step m₁ hC) rfl).trans
        (ih _ (by omega) n₂ (Red.step m₂ hC) r₂ rfl)
    -- a fan on another bad edge that avoids two fans on the same edge
    have avoid : ∀ {a b a' b' l₁ l₂ L₁ L₂}, Throw L a b l₁ L₁ → Throw L a b l₂ L₂ →
        (a', b') ∈ badSet L → (a', b') ≠ (a, b) → ∃ l₃ L₃, Throw L a' b' l₃ L₃ ∧
          fanSet a' l₃ ∩ fanSet a l₁ ⊆ segment ℝ a' b' ∧
          fanSet a' l₃ ∩ fanSet a l₂ ⊆ segment ℝ a' b' := by
      intro a b a' b' l₁ l₂ L₁ L₂ h₁ h₂ hb hne
      obtain ⟨l₃, L₃, h₃, hg⟩ := exists_throw (W := ∅) (Y := ∅) (Z := ∅) (X := ∅) hL hb.1 hb.2
        (h₁.leaves h₂ hb.1 hne) finite_empty finite_empty finite_empty (by simp) finite_empty
      have := hg.off
      rw [pt_zero] at this
      exact ⟨l₃, L₃, h₃, fun z hz => this ⟨hz.1, Or.inl (Or.inl hz.2)⟩,
        fun z hz => this ⟨hz.1, Or.inl (Or.inr hz.2)⟩⟩
    -- two first throws on the same edge
    have same : ∀ {a b l₁ l₂ L₁ L₂ B₁ B₂}, Throw L a b l₁ L₁ → Throw L a b l₂ L₂ → Red L₁ B₁ →
        Red L₂ B₂ → Mk B₁ B₂ := by
      intro a b l₁ l₂ L₁ L₂ B₁ B₂ h₁ h₂ r₁ r₂
      by_cases hb : ∃ e ∈ badSet L, e ≠ (a, b)
      · obtain ⟨⟨a', b'⟩, hb, hne⟩ := hb
        obtain ⟨l₃, L₃, h₃, d₁, d₂⟩ := avoid h₁ h₂ hb hne
        obtain ⟨C, hC⟩ := Red.exists (h₃.noFlat hL)
        exact (cross h₃ h₁ hne d₁ hC r₁).symm.trans (cross h₃ h₂ hne d₂ hC r₂)
      · push_neg at hb
        have hG : Good (L.dedges \ {(a, b)}) := fun e he => lt_of_le_of_ne
          (not_lt.1 fun h => he.2 (hb e ⟨he.1, h⟩)) (hL e he.1).symm
        have b₁ : L₁.IsBraided := (hG.union h₁.ok.edge_pos).braided h₁.eq
        have b₂ : L₂.IsBraided := (hG.union h₂.ok.edge_pos).braided h₂.eq
        exact ((r₁.of_braided b₁).symm.trans (throw_same hL hG h₁ h₂)).trans (r₂.of_braided b₂)
    cases h with
    | done hB e =>
      have hLb : L.IsBraided := by rw [isBraided_iff, e, ← isBraided_iff]; exact hB
      exact (Mk.same hLb e).symm.trans (h'.of_braided hLb)
    | @step _ L₁ _ a b l₁ h₁ r₁ =>
      cases h' with
      | done hB e =>
        have hLb : L.IsBraided := by rw [isBraided_iff, e, ← isBraided_iff]; exact hB
        have := h₁.mem_bad
        rw [bad_of_braided hLb] at this
        exact this.elim
      | @step _ L₂ _ a' b' l₂ h₂ r₂ =>
        by_cases he : (a', b') = (a, b)
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
          exact same h₁ h₂ r₁ r₂
        · obtain ⟨l₃, L₃, h₃, d₁, -⟩ := avoid h₁ h₁ h₂.mem_bad he
          obtain ⟨C, hC⟩ := Red.exists (h₃.noFlat hL)
          exact (cross h₃ h₁ he d₁ hC r₁).symm.trans (same h₃ h₂ hC r₂)

/-- **Two links have the same closed braid.** -/
def Cls (L L' : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  (NoFlat L ↔ NoFlat L') ∧ (NoFlat L → ∀ B B', Red L B → Red L' B' → Mk B B')

theorem cls_equivalence : Equivalence Cls where
  refl L := ⟨Iff.rfl, fun h _ _ h1 h2 => h1.unique h h2⟩
  symm := fun ⟨h, h'⟩ => ⟨h.symm, fun hL _ _ h1 h2 => (h' (h.2 hL) _ _ h2 h1).symm⟩
  trans := fun ⟨h, h'⟩ ⟨k, k'⟩ => ⟨h.trans k, fun hL _ _ h1 h2 => by
    obtain ⟨C, hC⟩ := Red.exists (h.1 hL)
    exact (h' hL _ _ h1 hC).trans (k' (h.1 hL) _ _ hC h2)⟩

lemma Cls.symm (h : Cls L L') : Cls L' L := cls_equivalence.symm h
lemma Cls.trans (h : Cls L L₁) (h' : Cls L₁ L₂) : Cls L L₂ := cls_equivalence.trans h h'

/-- Throwing an edge does not change the closed braid. -/
theorem Throw.cls (h : Throw L a b l L') (hL : NoFlat L) : Cls L L' :=
  ⟨⟨fun _ => h.noFlat hL, fun _ => hL⟩, fun _ _ _ h1 h2 => h1.unique hL (Red.step h h2)⟩

lemma noFlat_of_braided (h : L.IsBraided) : NoFlat L := fun e he =>
  ((isBraided_iff.1 h) e he).ne'

/-- Markov equivalent closed braids. -/
theorem Mk.cls (h : Mk L L') : Cls L L' := by
  have h1 := h.1
  have h2 := h.2.1
  exact ⟨⟨fun _ => noFlat_of_braided h2, fun _ => noFlat_of_braided h1⟩, fun _ _ _ r1 r2 =>
    ((r1.of_braided h1).symm.trans h).trans (r2.of_braided h2)⟩

/-- Closed braids with the same class are Markov equivalent. -/
theorem Cls.mk (h : Cls L L') (h1 : L.IsBraided) (h2 : L'.IsBraided) : Mk L L' :=
  h.2 (noFlat_of_braided h1) _ _ (Red.done h1 rfl) (Red.done h2 rfl)

/-- The class depends only on the edges. -/
theorem cls_same (h : L.dedges = L'.dedges) : Cls L L' := by
  refine ⟨by unfold NoFlat; rw [h], fun hL B B' h1 h2 => ?_⟩
  refine h1.unique hL ?_
  cases h2 with
  | done hB e => exact Red.done hB (h.trans e)
  | step h3 h4 =>
    exact Red.step ⟨by rw [h]; exact h3.mem, h3.bad, h3.ok, by rw [h]; exact h3.off,
      by rw [h]; exact h3.eq⟩ h4

end QOU.MathlibExt.PL
