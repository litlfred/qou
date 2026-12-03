import HeckeTemperleyLieb.RTL.AssocDiag

/-!
# R-TL associativity, loop counts

Step 1: the list iteration of `countLoops` counts equivalence classes. If `cycleGo` started at an
unseen middle point returns exactly that point's class, and the initial `seen` list is the set of
excluded points, then `countLoops` is the number of classes, counted by their least elements.
-/

namespace RTL
namespace Assoc

open Classical

section Count

variable (m : ℕ) (f1 f2 : Pt → Pt) (P : List ℕ) (r : ℕ → ℕ → Prop)

/-- The least element of its class among the non-excluded points below `m`. -/
def IsRep (j : ℕ) : Prop := j ∉ P ∧ ∀ x < m, x ∉ P → r x j → j ≤ x

/-- The hypotheses: `r` is an equivalence on the non-excluded points below `m`, and `cycleGo` from
such a point returns its class. -/
structure CountHyp : Prop where
  symm : ∀ x < m, ∀ y < m, x ∉ P → y ∉ P → r x y → r y x
  trans : ∀ x < m, ∀ y < m, ∀ z < m, x ∉ P → y ∉ P → z ∉ P → r x y → r y z → r x z
  cyc : ∀ j < m, j ∉ P → ∀ x, x ∈ cycleGo f1 f2 j (2 * m + 2) true j [j] ↔ (x < m ∧ x ∉ P ∧ r x j)

variable {m f1 f2 P r}

theorem countLoops_go (H : CountHyp m f1 f2 P r) (d : ℕ) : ∀ a seen, a + d = m →
    (∀ x < m, (x ∈ seen ↔ x ∈ P ∨ (x ∉ P ∧ ∃ y < a, y ∉ P ∧ r x y))) →
    countLoops m f1 f2 (List.range' a d) seen =
      ((Finset.Ico a m).filter (IsRep m P r)).card := by
  induction d with
  | zero =>
    intro a seen ha _
    subst ha; simp [countLoops]
  | succ d ih =>
    intro a seen ha hinv
    have ham : a < m := by omega
    rw [List.range'_succ, show Finset.Ico a m = insert a (Finset.Ico (a + 1) m) by
      ext x; simp; omega, Finset.filter_insert]
    simp only [countLoops]
    by_cases hs : a ∈ seen
    · have hc : seen.contains a = true := by simpa using hs
      rw [if_pos hc]
      have hnr : ¬IsRep m P r a := by
        rintro ⟨haP, hmin⟩
        rcases (hinv a ham).mp hs with h | ⟨-, y, hy, hyP, hry⟩
        · exact haP h
        · have := hmin y (by omega) hyP (H.symm a ham y (by omega) haP hyP hry); omega
      rw [if_neg hnr]
      refine ih (a + 1) seen (by omega) fun x hx => ?_
      rw [hinv x hx]
      constructor
      · rintro (h | ⟨h1, y, hy, h2, h3⟩)
        · exact Or.inl h
        · exact Or.inr ⟨h1, y, by omega, h2, h3⟩
      · rintro (h | ⟨h1, y, hy, h2, h3⟩)
        · exact Or.inl h
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hy with hy | rfl
          · exact Or.inr ⟨h1, y, hy, h2, h3⟩
          · rcases (hinv y ham).mp hs with h | ⟨-, y', hy', hy'P, hry'⟩
            · exact absurd h h2
            · exact Or.inr ⟨h1, y', hy', hy'P,
                H.trans x hx y ham y' (by omega) h1 h2 hy'P h3 hry'⟩
    · have hc : ¬seen.contains a = true := by simpa using hs
      rw [if_neg hc]
      have haP : a ∉ P := fun h => hs ((hinv a ham).mpr (Or.inl h))
      have hlow : ∀ y < a, y ∉ P → ¬r a y := fun y hy hyP hr =>
        hs ((hinv a ham).mpr (Or.inr ⟨haP, y, hy, hyP, hr⟩))
      have hrep : IsRep m P r a := by
        refine ⟨haP, fun x hx hxP hrx => ?_⟩
        by_contra hlt
        exact hlow x (by omega) hxP (H.symm x hx a ham hxP haP hrx)
      rw [if_pos hrep, Finset.card_insert_of_notMem (by simp)]
      congr 1
      refine ih (a + 1) _ (by omega) fun x hx => ?_
      rw [List.mem_append, H.cyc a ham haP x, hinv x hx]
      constructor
      · rintro (⟨-, h1, h2⟩ | h | ⟨h1, y, hy, h2, h3⟩)
        · exact Or.inr ⟨h1, a, by omega, haP, h2⟩
        · exact Or.inl h
        · exact Or.inr ⟨h1, y, by omega, h2, h3⟩
      · rintro (h | ⟨h1, y, hy, h2, h3⟩)
        · exact Or.inr (Or.inl h)
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hy with hy | rfl
          · exact Or.inr (Or.inr ⟨h1, y, hy, h2, h3⟩)
          · exact Or.inl ⟨hx, h1, h3⟩

/-- `countLoops` counts the classes, by their least elements. -/
theorem countLoops_eq (H : CountHyp m f1 f2 P r) :
    countLoops m f1 f2 (List.range m) P = ((Finset.range m).filter (IsRep m P r)).card := by
  rw [List.range_eq_range', Finset.range_eq_Ico]
  exact countLoops_go H m 0 P (by omega) fun x _ => by simp

end Count

end Assoc
end RTL
