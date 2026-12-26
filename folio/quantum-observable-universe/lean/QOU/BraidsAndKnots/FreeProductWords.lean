import Mathlib.GroupTheory.CoprodI
import Mathlib.Algebra.Group.Conj

set_option autoImplicit false

/-!
# Reduced words, involutions and the centre of a free product of groups

`G i` is a family of groups and `CoprodI G` its free product. A list of letters is *reduced* when no
letter is `1` and neighbours lie in different factors.

* `ev_injective`: two reduced lists with the same product are equal.
* `length_le`: a reduced list is the shortest list with its product.
* `involution`: an element of square `1` is `1` or is conjugate to an element of a factor.
* `sq_ne_one_of_cyclic`: a nonempty reduced list whose first and last letters lie in different
  factors has square different from `1`.
* `eq_one_of_central`: an element that commutes with every letter is `1`, when there are two
  nontrivial factors.

-- Ref: [serre1980] J.-P. Serre, Trees (1980), §1.3
-/

namespace QOU.BraidsAndKnots.FreeProductWords

open Monoid

variable {ι : Type*} {G : ι → Type*} [∀ i, Group (G i)]

/-- The product of a list of letters. -/
def ev (l : List (Σ i, G i)) : CoprodI G := (l.map fun x => CoprodI.of x.2).prod

/-- No letter is `1`, and neighbours lie in different factors. -/
def Reduced (l : List (Σ i, G i)) : Prop :=
  (∀ x ∈ l, x.2 ≠ 1) ∧ l.IsChain fun x y => x.1 ≠ y.1

@[simp] theorem ev_nil : ev ([] : List (Σ i, G i)) = 1 := rfl

@[simp] theorem ev_cons (x : Σ i, G i) (l : List (Σ i, G i)) :
    ev (x :: l) = CoprodI.of x.2 * ev l := by simp [ev]

@[simp] theorem ev_append (l l' : List (Σ i, G i)) : ev (l ++ l') = ev l * ev l' := by simp [ev]

theorem Reduced.tail {x : Σ i, G i} {l : List (Σ i, G i)} (h : Reduced (x :: l)) : Reduced l :=
  ⟨fun y hy => h.1 y (List.mem_cons_of_mem _ hy), h.2.tail⟩

theorem Reduced.append {l l' : List (Σ i, G i)} (h : Reduced l) (h' : Reduced l')
    (hne : ∀ x ∈ l.getLast?, ∀ y ∈ l'.head?, x.1 ≠ y.1) : Reduced (l ++ l') :=
  ⟨fun x hx => (List.mem_append.mp hx).elim (h.1 x) (h'.1 x),
    List.isChain_append.mpr ⟨h.2, h'.2, hne⟩⟩

theorem Reduced.left {l l' : List (Σ i, G i)} (h : Reduced (l ++ l')) : Reduced l :=
  ⟨fun x hx => h.1 x (List.mem_append_left _ hx), (List.isChain_append.mp h.2).1⟩

theorem Reduced.right {l l' : List (Σ i, G i)} (h : Reduced (l ++ l')) : Reduced l' :=
  ⟨fun x hx => h.1 x (List.mem_append_right _ hx), (List.isChain_append.mp h.2).2.1⟩

section Decidable

variable [DecidableEq ι] [∀ i, DecidableEq (G i)]

/-- **Reduced lists are determined by their product.** -/
theorem ev_injective {l l' : List (Σ i, G i)} (h : Reduced l) (h' : Reduced l')
    (e : ev l = ev l') : l = l' := by
  have := CoprodI.Word.equiv.symm.injective
    (a₁ := (⟨l, h.1, h.2⟩ : CoprodI.Word G)) (a₂ := ⟨l', h'.1, h'.2⟩) e
  exact congrArg CoprodI.Word.toList this

theorem exists_reduced (l : List (Σ i, G i)) :
    ∃ r, Reduced r ∧ ev r = ev l ∧ r.length ≤ l.length := by
  induction l with
  | nil => exact ⟨[], ⟨by simp, List.isChain_nil⟩, rfl, le_rfl⟩
  | cons x l ih =>
    obtain ⟨r, hr, he, hl⟩ := ih
    by_cases hx : x.2 = 1
    · exact ⟨r, hr, by rw [ev_cons, hx, map_one, one_mul, he], by simp; omega⟩
    cases r with
    | nil =>
      exact ⟨[x], ⟨by simpa using hx, List.isChain_singleton _⟩, by rw [ev_cons, ev_cons, he],
        by simp⟩
    | cons y r =>
      by_cases hxy : x.1 = y.1
      · obtain ⟨i, a⟩ := x
        obtain ⟨j, b⟩ := y
        obtain rfl : i = j := hxy
        rw [ev_cons] at he
        by_cases hab : a * b = 1
        · refine ⟨r, hr.tail, ?_, by simp at hl ⊢; omega⟩
          rw [ev_cons, ← he, ← mul_assoc, ← map_mul, hab, map_one, one_mul]
        · refine ⟨⟨i, a * b⟩ :: r, ⟨?_, ?_⟩, ?_, by simp at hl ⊢; omega⟩
          · intro z hz
            rcases List.mem_cons.mp hz with rfl | hz
            · exact hab
            · exact hr.1 z (List.mem_cons_of_mem _ hz)
          · cases r with
            | nil => exact List.isChain_singleton _
            | cons z r =>
              obtain ⟨h1, h2⟩ := List.isChain_cons_cons.mp hr.2
              exact List.isChain_cons_cons.mpr ⟨h1, h2⟩
          · rw [ev_cons, ev_cons, ← he, map_mul, mul_assoc]
      · refine ⟨x :: y :: r, ⟨?_, List.isChain_cons_cons.mpr ⟨hxy, hr.2⟩⟩, ?_, by simp at hl ⊢; omega⟩
        · intro z hz
          rcases List.mem_cons.mp hz with rfl | hz
          · exact hx
          · exact hr.1 z hz
        · rw [ev_cons, ev_cons x l, he]

/-- **A reduced list is the shortest one with its product.** -/
theorem length_le {l l' : List (Σ i, G i)} (h : Reduced l) (e : ev l = ev l') :
    l.length ≤ l'.length := by
  obtain ⟨r, hr, he, hl⟩ := exists_reduced l'
  rwa [ev_injective h hr (e.trans he.symm)]

theorem exists_reduced_eq (x : CoprodI G) : ∃ l : List (Σ i, G i), Reduced l ∧ ev l = x :=
  ⟨(CoprodI.Word.equiv x).toList, ⟨(CoprodI.Word.equiv x).ne_one, (CoprodI.Word.equiv x).chain_ne⟩,
    CoprodI.Word.equiv.symm_apply_apply x⟩

/-- A cyclically reduced list of at least two letters does not have square `1`. -/
theorem sq_ne_one_of_cyclic {l : List (Σ i, G i)} (h : Reduced l) (h0 : l ≠ [])
    (hc : ∀ x ∈ l.getLast?, ∀ y ∈ l.head?, x.1 ≠ y.1) : ev l * ev l ≠ 1 := by
  intro e
  rw [← ev_append] at e
  have := length_le (h.append h hc) (l' := []) e
  simp at this
  exact h0 this

/-- **Involutions of a free product.** An element of square `1` is `1` or is conjugate to an element
of square `1` of one factor. -/
theorem involution : ∀ (n : ℕ) (l : List (Σ i, G i)), l.length ≤ n → Reduced l →
    ev l * ev l = 1 → ev l = 1 ∨ ∃ (i : ι) (g : G i), g ≠ 1 ∧ g * g = 1 ∧
      IsConj (CoprodI.of g) (ev l) := by
  intro n
  induction n with
  | zero =>
    intro l hl _ _
    left; rw [List.length_eq_zero_iff.mp (Nat.le_zero.mp hl), ev_nil]
  | succ n ih =>
    intro l hl hr e
    match l, hl, hr, e with
    | [], _, _, _ => left; rfl
    | ⟨i, a⟩ :: t, hl, hr, e =>
      rcases List.eq_nil_or_concat t with rfl | ⟨m, ⟨j, b⟩, rfl⟩
      · right
        refine ⟨i, a, hr.1 _ (List.mem_cons_self), ?_, by rw [ev_cons, ev_nil, mul_one]⟩
        apply CoprodI.of_injective i
        simpa using e
      · by_cases hij : j = i
        · subst hij
          have hc : IsConj (ev (m ++ [⟨j, b * a⟩])) (ev (⟨j, a⟩ :: (m ++ [⟨j, b⟩]))) := by
            rw [isConj_iff]
            exact ⟨CoprodI.of a, by simp [mul_assoc]⟩
          obtain ⟨r, hr', he, hl'⟩ := exists_reduced (m ++ [(⟨j, b * a⟩ : Σ i, G i)])
          rw [← he] at hc
          have hsq : ev r * ev r = 1 := by
            obtain ⟨c, hc⟩ := isConj_iff.mp hc.symm
            rw [← hc, conj_mul, List.concat_eq_append] at *
            rw [e]; simp
          rcases ih r (by simp at hl hl' ⊢; omega) hr' hsq with h | ⟨k, g, h1, h2, h3⟩
          · left; rw [h] at hc; simpa using isConj_one_right.mp hc
          · right; exact ⟨k, g, h1, h2, h3.trans (by simpa using hc)⟩
        · exact absurd e (sq_ne_one_of_cyclic hr (by simp)
            (by rw [List.concat_eq_append, ← List.cons_append, List.getLast?_append]; simpa using hij))

/-- **The centre of a free product.** -/
theorem eq_one_of_central (hn : ∀ i : ι, ∃ (j : ι) (g : G j), j ≠ i ∧ g ≠ 1) (x : CoprodI G)
    (hx : ∀ (j : ι) (g : G j), Commute (CoprodI.of g) x) : x = 1 := by
  obtain ⟨l, hr, rfl⟩ := exists_reduced_eq x
  rcases List.eq_nil_or_concat l with rfl | ⟨m, ⟨k, b⟩, rfl⟩
  · rfl
  exfalso
  rw [List.concat_eq_append] at *
  obtain ⟨⟨i, a⟩, t, ht⟩ := List.exists_cons_of_ne_nil (l := m ++ [(⟨k, b⟩ : Σ i, G i)]) (by simp)
  obtain ⟨j, g, hj, hg⟩ := hn i
  have h1 : Reduced ((⟨j, g⟩ : Σ i, G i) :: (m ++ [⟨k, b⟩])) := by
    refine ⟨?_, ?_⟩
    · intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · exact hg
      · exact hr.1 z hz
    · rw [ht]; exact List.isChain_cons_cons.mpr ⟨hj, ht ▸ hr.2⟩
  have hc := (hx j g).eq
  by_cases hjk : k = j
  · subst hjk
    have := length_le h1 (l' := m ++ [(⟨k, b * g⟩ : Σ i, G i)])
      (by simpa [mul_assoc] using hc)
    simp at this
    omega
  · have h2 : Reduced ((m ++ [(⟨k, b⟩ : Σ i, G i)]) ++ [⟨j, g⟩]) :=
      hr.append ⟨by simpa using hg, List.isChain_singleton _⟩ (by simpa using hjk)
    have := ev_injective h1 h2 (by simpa [mul_assoc] using hc)
    rw [ht] at this
    exact hj (congrArg Sigma.fst (List.cons.inj this).1)

end Decidable

end QOU.BraidsAndKnots.FreeProductWords
