import MathlibExt.MisraMiwa.SignatureSum
import MathlibExt.MisraMiwa.Strings
import Mathlib.Algebra.Group.Indicator

/-!
# Content words of partitions

`words W n β w` is the number of ways to take `n` beads steps to the left, starting with the bead
diagram `β` and ending with the vacuum, such that the step number `l`, counted from the end, has the
residue `w l`. For the bead diagram of a partition `l` it is the number of standard tableaux of
shape `l` in which the entry `l` has the residue `w l`.

`exists_leading`: for every partition `l` and every residue `i`, a combination with leading term `l`
has no words with more than `a` last letters `i`, and its words with `a` last letters `i` are `a !`
times those of a combination with leading term `ẽ_i ^ a l`, where `a` is the greatest number with
`ẽ_i ^ a l ≠ 0`.
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset Function

variable {e : ℕ}

/-- The letter of a bead diagram at a place. -/
def letter (β : ℤ → Bool) (i : ZMod e) : Wd := fun x =>
  if (x : ZMod e) = i then (if β x = β (x + 1) then none else some (β (x + 1))) else none

/-- The bead diagram `β` with other letters. -/
def put (β : ℤ → Bool) (u : Wd) (x : ℤ) : Bool :=
  ((u x).map not).getD ((u (x - 1)).getD (β x))

/-- Moving a bead from `x + 1` to `x`. -/
def rm (β : ℤ → Bool) (x : ℤ) : ℤ → Bool := update (update β x true) (x + 1) false

/-- The number of ways to reach the vacuum with given residues. -/
noncomputable def words (W : Finset ℤ) : ℕ → (ℤ → Bool) → (ℕ → ZMod e) → ℤ
  | 0, β, _ => Set.indicator {(Maya.vac 0).bead} 1 β
  | n + 1, β, w => ∑ x ∈ W,
      if (x : ZMod e) = w n ∧ β x = false ∧ β (x + 1) = true then words W n (rm β x) w else 0

theorem val_letter (M : Maya) (i : ZMod e) : val ∘ letter M.bead i = M.sig i := funext fun x => by
  simp only [comp_apply, letter, Maya.sig]
  split_ifs with h1 h2 <;> cases h3 : M.bead x <;> cases h4 : M.bead (x + 1) <;> simp_all [val]

theorem letter_eq_true {β : ℤ → Bool} {i : ZMod e} {x : ℤ} :
    letter β i x = some true ↔ (x : ZMod e) = i ∧ β x = false ∧ β (x + 1) = true := by
  simp only [letter]
  split_ifs with h1 h2 <;> cases h3 : β x <;> cases h4 : β (x + 1) <;> simp_all

section Put

variable (he : e ≠ 1) {β : ℤ → Bool} {i : ZMod e} {u : Wd} (h : Same u (letter β i))

theorem cast_eq_of_ne_none {x : ℤ} (hx : letter β i x ≠ none) : (x : ZMod e) = i := by
  by_contra h
  exact hx (if_neg h)

include he h

theorem next_none {x y : ℤ} (hxy : x = y + 1 ∨ y = x + 1) (hx : u x ≠ none) : u y = none := by
  by_contra hy
  have h1 := cast_eq_of_ne_none fun e => hx ((h x).2 e)
  have h2 := cast_eq_of_ne_none fun e => hy ((h y).2 e)
  exact Maya.cast_ne he hxy (h1.trans h2.symm)

theorem letter_put : letter (put β u) i = u := funext fun x => by
  by_cases hx : (x : ZMod e) = i
  · rcases h1 : u x with _ | b
    · have h2 : β x = β (x + 1) := by
        by_contra h3
        have := (h x).1 h1
        rw [letter, if_pos hx, if_neg h3] at this
        cases this
      have h3 : ∀ y : ℤ, (y = x + 1 ∨ x = y + 1) → u y = none := fun y hy => by
        by_contra h4
        exact Maya.cast_ne he hy ((cast_eq_of_ne_none fun e => h4 ((h y).2 e)).trans hx.symm)
      rw [letter, if_pos hx, if_pos]
      simp [put, h1, h3 (x + 1) (.inl rfl), h3 (x - 1) (.inr (by ring)), h2]
    · have h2 : u (x + 1) = none := next_none he h (.inr rfl) (by rw [h1]; simp)
      have h3 : put β u x = !b := by simp [put, h1]
      have h4 : put β u (x + 1) = b := by simp [put, h1, h2]
      rw [letter, if_pos hx, h3, h4, if_neg (by cases b <;> simp)]
  · rw [letter, if_neg hx]
    exact ((h x).2 (if_neg hx)).symm

theorem rm_put {x : ℤ} (hx : u x = some true) :
    rm (put β u) x = put β (update u x (some false)) := funext fun y => by
  have h2 : u (x + 1) = none := next_none he h (.inr rfl) (by rw [hx]; simp)
  by_cases h3 : y = x + 1
  · subst h3
    have h6 : update u x (some false) (x + 1 - 1) = some false := by
      rw [add_sub_cancel_right]; exact update_self _ _ _
    simp [rm, put, h2, h6]
  · by_cases h4 : y = x
    · subst h4
      simp [rm, put]
    · have h5 : y - 1 ≠ x := by omega
      simp [rm, put, update_of_ne h3, update_of_ne h4, update_of_ne h5]

omit he h in
theorem put_letter : put β (letter β i) = β := funext fun x => by
  have h0 : Same (letter β i) (letter β i) := fun _ => Iff.rfl
  rcases h1 : letter β i x with _ | b
  · rcases h2 : letter β i (x - 1) with _ | b
    · simp [put, h1, h2]
    · simp only [put, h1, h2, Option.map_none, Option.getD_none, Option.getD_some]
      simp only [letter] at h2
      split_ifs at h2 with h3 h4
      rw [sub_add_cancel] at h2
      exact (Option.some_inj.1 h2).symm
  · simp only [put, h1, Option.map_some, Option.getD_some]
    simp only [letter] at h1
    split_ifs at h1 with h3 h4
    rw [← Option.some_inj.1 h1]
    cases h5 : β x <;> cases h6 : β (x + 1) <;> simp_all

theorem words_put {W : Finset ℤ} {n : ℕ} {w : ℕ → ZMod e} (hw : w n = i) :
    words W (n + 1) (put β u) w = del W (fun v => words W n (put β v) w) u := by
  rw [words, del]
  refine sum_congr rfl fun x _ => ?_
  have h1 := letter_eq_true (β := put β u) (i := i) (x := x)
  rw [letter_put he h] at h1
  rw [hw]
  by_cases h2 : u x = some true
  · rw [if_pos (h1.1 h2), if_pos h2, rm_put he h h2]
  · rw [if_neg fun h3 => h2 (h1.2 h3), if_neg h2]

theorem words_put_iterate {W : Finset ℤ} {m : ℕ} {w : ℕ → ZMod e} (a : ℕ)
    (hw : ∀ l, m ≤ l → l < m + a → w l = i) :
    words W (m + a) (put β u) w = (del W)^[a] (fun v => words W m (put β v) w) u := by
  induction a generalizing u with
  | zero => rfl
  | succ a ih =>
    rw [← add_assoc, words_put he h (hw (m + a) (by omega) (by omega)), iterate_succ_apply']
    refine sum_congr rfl fun x _ => ?_
    split_ifs with hx
    · exact ih (h.update (fun e => by rw [(h x).2 e] at hx; cases hx) false)
        fun l h1 h2 => hw l h1 (by omega)
    · rfl

end Put

/-- `β` is smaller than `γ`: at the last place where they differ, `γ` has a bead. -/
def LowerB (β γ : ℤ → Bool) : Prop :=
  ∃ y, β y = false ∧ γ y = true ∧ ∀ x, y < x → β x = γ x

theorem Lower.put (he : e ≠ 1) {β : ℤ → Bool} {i : ZMod e} {u v : Wd}
    (h : Same u (letter β i)) (hv : Lower v u) : LowerB (put β v) (put β u) := by
  obtain ⟨h1, y, h2, h3, h4⟩ := hv
  have h5 : Same v (letter β i) := fun x => (h1 x).trans (h x)
  have h6 : u (y + 1) = none := next_none he h (.inr rfl) (by rw [h3]; simp)
  have h7 : v (y + 1) = none := next_none he h5 (.inr rfl) (by rw [h2]; simp)
  refine ⟨y + 1, by simp [MisraMiwa.put, h7, h2], by simp [MisraMiwa.put, h6, h3], fun x hx => ?_⟩
  simp only [MisraMiwa.put]
  rw [h4 x (by omega), h4 (x - 1) (by omega)]

namespace Rows

open Maya

/-- Good letters are good nodes. -/
theorem chain_of_goodN (he : e ≠ 1) {β : ℤ → Bool} {i : ZMod e} {a : ℕ} {u v : Wd}
    (h : GoodN a u v) (hu : Same u (letter β i)) : ∀ l : Rows, put β v = l.maya.bead →
    ∃ l' : Rows, put β u = l'.maya.bead ∧ Chain i l' a l := by
  induction h with
  | zero => exact fun l hl => ⟨l, hl, .zero⟩
  | succ h1 h2 ih =>
    rename_i a u v v'
    intro l hl
    have hv : Same v (letter β i) := fun x => (h1.same x).trans (hu x)
    have hv' : Same v' (letter β i) := fun x => (h2.same x).trans (hv x)
    obtain ⟨p, hp, rfl⟩ := h2
    have hvp := val_eq_one.1 hp.val
    have hb : letter l.maya.bead i p = some true := by
      rw [← hl, letter_put he hv', update_self]
    obtain ⟨-, b1, b2⟩ := letter_eq_true.1 hb
    obtain ⟨M, hM⟩ := exists_moves' b1 b2
    have hMv : M.bead = put β v := by
      have h3 := rm_put he hv' (x := p) (update_self _ _ _)
      rw [update_idem, ← hvp, update_eq_self, hl] at h3
      rw [← h3]
      funext x
      by_cases h4 : x = p + 1
      · subst h4; rw [hM.h2, rm, update_self]
      · by_cases h5 : x = p
        · subst h5; rw [hM.h1, rm, update_of_ne h4, update_self]
        · rw [rm, update_of_ne h4, update_of_ne h5, hM.other x h5 h4]
    obtain ⟨j, l', rfl, h3, rfl⟩ := exists_adds' hM
    obtain ⟨l₀, h4, h5⟩ := ih hu l' hMv.symm
    refine ⟨l₀, h4, .succ h5 ⟨j, h3, ?_⟩⟩
    rwa [← val_letter, hMv, letter_put he hv]

/-- **The signature rule and content words.** -/
theorem exists_leading (he : e ≠ 1) (W : Finset ℤ) (l : Rows) (i : ZMod e)
    (hW : ∀ x ∉ W, l.maya.bead x = l.maya.bead (x + 1)) :
    ∃ (a : ℕ) (l₀ : Rows) (L L₀ : List (ℤ × (ℤ → Bool))),
      Chain i l₀ a l ∧ (¬ ∃ l', Low l' i l₀) ∧
      (∀ b ∈ L, LowerB b.2 l.maya.bead) ∧ (∀ b ∈ L₀, LowerB b.2 l₀.maya.bead) ∧
      (∀ (m : ℕ) (w : ℕ → ZMod e), (∀ j, m ≤ j → j < m + a → w j = i) →
        words W (m + a) l.maya.bead w + (L.map fun b => b.1 * words W (m + a) b.2 w).sum
          = a.factorial *
            (words W m l₀.maya.bead w + (L₀.map fun b => b.1 * words W m b.2 w).sum)) ∧
      ∀ (m : ℕ) (w : ℕ → ZMod e), (∀ j, m ≤ j → j < m + (a + 1) → w j = i) →
        words W (m + (a + 1)) l.maya.bead w
          + (L.map fun b => b.1 * words W (m + (a + 1)) b.2 w).sum = 0 := by
  set β := l.maya.bead with hβ
  have h0 : Same (letter β i) (letter β i) := fun _ => Iff.rfl
  obtain ⟨a, u₀, L, L₀, h1, h2, h3, h4, h5, h6⟩ := exists_lead W (letter β i) fun x hx => by
    simp only [letter]; rw [if_pos (hW x hx), ite_self]
  have hu : Same u₀ (letter β i) := fun x => (h5.same x).symm
  obtain ⟨l₀, h7, h8⟩ := chain_of_goodN he h5 hu l put_letter
  refine ⟨a, l₀, L.map fun b => (b.1, put β b.2), L₀.map fun b => (b.1, put β b.2), h8, ?_, ?_, ?_,
    fun m w hw => ?_, fun m w hw => ?_⟩
  · rw [exists_low_iff' he, ← val_letter, ← h7, letter_put he hu]
    exact h6
  · intro b hb
    obtain ⟨c, hc, rfl⟩ := List.mem_map.1 hb
    have := (h1 c hc).put he h0
    rwa [put_letter] at this
  · intro b hb
    obtain ⟨c, hc, rfl⟩ := List.mem_map.1 hb
    rw [← h7]
    exact (h2 c hc).put he hu
  · have h9 := h3 fun v => words W m (put β v) w
    rw [lead, ← words_put_iterate he h0 a hw, put_letter, lead, h7] at h9
    rw [List.map_map, List.map_map]
    refine Eq.trans ?_ h9
    congr 2
    exact List.map_congr_left fun b hb => by
      rw [← words_put_iterate he (h1 b hb).1 a hw]; rfl
  · have h9 := h4 fun v => words W m (put β v) w
    rw [lead, ← words_put_iterate he h0 (a + 1) hw, put_letter] at h9
    rw [List.map_map, ← h9]
    congr 2
    exact List.map_congr_left fun b hb => by
      rw [← words_put_iterate he (h1 b hb).1 (a + 1) hw]; rfl

end Rows

end MisraMiwa
