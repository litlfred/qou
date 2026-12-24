/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Tile

set_option autoImplicit false

/-!
# The word of a band

The band between the strand positions `g` and `h = g + d + 1` is the conjugate
`σ_g ⋯ σ_{h-2} σ_{h-1}^{±1} σ_{h-2}⁻¹ ⋯ σ_g⁻¹` (`bandWord`). Its two strands pass over all the others, the others keep their order,
and the two strands cross once (`Tile.Over`, `over_bandWord`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set GeomBraid QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ}

/-- The strands `a` and `b` of a tile pass over all the others, the others keep their order, and at a common `y` the strand `a` is above
`b` when `e = 1` and below it when `e = -1`. -/
structure Tile.Over (t : Tile n) (a b : Fin n) (e : ℝ) : Prop where
  other_z : ∀ p, p ≠ a → p ≠ b → ∀ j, (t.pos p j).2 ≤ 0
  other_y : ∀ p p', p ≠ a → p ≠ b → p' ≠ a → p' ≠ b → p < p' → ∀ j, (t.pos p' j).1 < (t.pos p j).1
  side : ∀ c, c = a ∨ c = b → ∀ p, p ≠ a → p ≠ b → ∀ j,
    0 ≤ ((t.pos c j).1 - (t.pos p j).1) * ((t.pos c (j + 1)).1 - (t.pos p (j + 1)).1)
  above : ∀ c, c = a ∨ c = b → ∀ p, p ≠ a → p ≠ b → ∀ j, (t.pos c j).1 = (t.pos p j).1 → (t.pos p j).2 < (t.pos c j).2
  pair_side : ∀ j, 0 ≤ ((t.pos a j).1 - (t.pos b j).1) * ((t.pos a (j + 1)).1 - (t.pos b (j + 1)).1)
  pair_over : ∀ j, (t.pos a j).1 = (t.pos b j).1 → 0 < e * ((t.pos a j).2 - (t.pos b j).2)
  le_one : ∀ c, c = a ∨ c = b → ∀ j, (t.pos c j).2 ≤ 1

/-- The property is inherited by products. -/
theorem Tile.Over.mul {s t : Tile n} {a b : Fin n} {e : ℝ} (hs : s.Over a b e) (ht : t.Over (s.perm a) (s.perm b) e) :
    (s * t).Over a b e := by
  have ne : ∀ {p q}, p ≠ q → s.perm p ≠ s.perm q := fun h h' => h (s.perm.injective h')
  have im : ∀ {c}, c = a ∨ c = b → s.perm c = s.perm a ∨ s.perm c = s.perm b := by rintro _ (rfl | rfl); exacts [.inl rfl, .inr rfl]
  have cas : ∀ j, j < s.K ∨ ∃ i, j = s.K + i := fun j => (lt_or_ge j s.K).imp_right Nat.exists_eq_add_of_le
  refine ⟨fun p h1 h2 j => ?_, fun p p' h1 h2 h3 h4 h j => ?_, fun c hc p h1 h2 j => ?_, fun c hc p h1 h2 j => ?_, fun j => ?_,
    fun j => ?_, fun c hc j => ?_⟩ <;> rcases cas j with h0 | ⟨i, rfl⟩
  · rw [Tile.mul_pos_le _ _ h0.le]; exact hs.other_z p h1 h2 j
  · rw [Tile.mul_pos_add]; exact ht.other_z _ (ne h1) (ne h2) i
  · rw [Tile.mul_pos_le _ _ h0.le, Tile.mul_pos_le _ _ h0.le]; exact hs.other_y p p' h1 h2 h3 h4 h j
  · rw [Tile.mul_pos_add, Tile.mul_pos_add]
    refine ht.other_y _ _ (ne h1) (ne h2) (ne h3) (ne h4) ?_ i
    have := hs.other_y p p' h1 h2 h3 h4 h s.K
    rw [s.pos_last _ _ le_rfl, s.pos_last _ _ le_rfl] at this
    simp only [lvl, neg_lt_neg_iff, add_lt_add_iff_right, Nat.cast_lt] at this
    exact this
  · rw [Tile.mul_pos_le _ _ h0.le, Tile.mul_pos_le _ _ h0.le, Tile.mul_pos_le _ _ h0, Tile.mul_pos_le _ _ h0]; exact hs.side c hc p h1 h2 j
  · rw [Nat.add_assoc, Tile.mul_pos_add, Tile.mul_pos_add, Tile.mul_pos_add, Tile.mul_pos_add]; exact ht.side _ (im hc) _ (ne h1) (ne h2) i
  · rw [Tile.mul_pos_le _ _ h0.le, Tile.mul_pos_le _ _ h0.le]; exact hs.above c hc p h1 h2 j
  · rw [Tile.mul_pos_add, Tile.mul_pos_add]; exact ht.above _ (im hc) _ (ne h1) (ne h2) i
  · rw [Tile.mul_pos_le _ _ h0.le, Tile.mul_pos_le _ _ h0.le, Tile.mul_pos_le _ _ h0, Tile.mul_pos_le _ _ h0]; exact hs.pair_side j
  · rw [Nat.add_assoc, Tile.mul_pos_add, Tile.mul_pos_add, Tile.mul_pos_add, Tile.mul_pos_add]; exact ht.pair_side i
  · rw [Tile.mul_pos_le _ _ h0.le, Tile.mul_pos_le _ _ h0.le]; exact hs.pair_over j
  · rw [Tile.mul_pos_add, Tile.mul_pos_add]; exact ht.pair_over i
  · rw [Tile.mul_pos_le _ _ h0.le]; exact hs.le_one c hc j
  · rw [Tile.mul_pos_add]; exact ht.le_one _ (im hc) i

/-- **The tile of a band**: two pieces, the strands `a` and `b` meet the middle of the band at the heights `α` and `β`, the others are
constant. -/
noncomputable def bandTile (a b : Fin n) (α β : ℝ) : Tile n where
  K := 2
  pos p j := if j = 0 then (-lvl p, 0) else if j = 1 then
      (if p = a then (-(lvl a + lvl b) / 2, α) else if p = b then (-(lvl a + lvl b) / 2, β) else (-lvl p, 0))
    else (-lvl (Equiv.swap a b p), 0)
  perm := Equiv.swap a b
  pos_zero _ := if_pos rfl
  pos_last p j h := by rw [if_neg (by omega), if_neg (by omega)]
  pos_le p j := by
    have h1 := one_le_lvl a; have h2 := one_le_lvl b; have h3 := one_le_lvl p; have h4 := one_le_lvl (Equiv.swap a b p)
    split_ifs <;> simp only <;> linarith

lemma endPerm_single (c : BraidCrossing n) : endPerm [c] = crossingSwap c := by
  simp [endPerm, prefixPerm_succ', prefixPerm]

/-- The tile of a letter. -/
lemma wordTile_single (c : BraidCrossing n) : wordTile [c] = bandTile (loIdx c.gen) (hiIdx c.gen) (sg c) (-sg c) := by
  refine Tile.ext rfl ?_ (endPerm_single c)
  funext p j
  rcases j with _ | _ | j
  · exact (wordTile [c]).pos_zero p
  · have h := stripYZ_mid [c] (s := 0) (by simp) p
    have h' : (wordTile [c]).pos p 1 = mid c p := by simpa [wordTile, wordPos, prefixPerm] using h
    rw [h', bandTile]
    have hl := GenBraid.lvl_lo_hi c.gen
    by_cases h1 : p = loIdx c.gen
    · subst h1; rw [mid_lo]; simp [hl]; ring
    by_cases h2 : p = hiIdx c.gen
    · subst h2; rw [mid_hi]; simp [h1, hl]; ring
    · rw [mid_other c h1 h2]; simp [h1, h2]
  · rw [(wordTile [c]).pos_last p _ (by show 2 ≤ _; omega), (bandTile _ _ _ _).pos_last p _ (by show 2 ≤ _; omega)]
    exact congrArg (fun σ : Equiv.Perm (Fin n) => ((-lvl (σ p), 0) : ℝ × ℝ)) (endPerm_single c)

/-- The positions of a strand of a letter. -/
private lemma letter_cases (c : BraidCrossing n) (p : Fin n) :
    ∃ y0 y1 y2 z : ℝ, (∀ j, (wordTile [c]).pos p j = if j = 0 then (y0, 0) else if j = 1 then (y1, z) else (y2, 0)) ∧
      ((p = loIdx c.gen ∧ y0 = -(c.gen.val : ℝ) - 1 ∧ y1 = -(c.gen.val : ℝ) - 3 / 2 ∧ y2 = -(c.gen.val : ℝ) - 2 ∧ z = sg c) ∨
      (p = hiIdx c.gen ∧ y0 = -(c.gen.val : ℝ) - 2 ∧ y1 = -(c.gen.val : ℝ) - 3 / 2 ∧ y2 = -(c.gen.val : ℝ) - 1 ∧ z = -sg c) ∨
      (p ≠ loIdx c.gen ∧ p ≠ hiIdx c.gen ∧ y0 = -(p.val : ℝ) - 1 ∧ y1 = -(p.val : ℝ) - 1 ∧ y2 = -(p.val : ℝ) - 1 ∧ z = 0 ∧
        ((p.val : ℝ) + 1 ≤ c.gen.val ∨ (c.gen.val : ℝ) + 2 ≤ p.val))) := by
  have L : lvl (loIdx c.gen) = (c.gen.val : ℝ) + 1 := rfl
  have H : lvl (hiIdx c.gen) = (c.gen.val : ℝ) + 2 := by
    show ((c.gen.val + 1 : ℕ) : ℝ) + 1 = _; push_cast; ring
  rw [wordTile_single]
  by_cases h1 : p = loIdx c.gen
  · refine ⟨_, _, _, _, fun j => ?_, .inl ⟨h1, rfl, rfl, rfl, rfl⟩⟩
    subst h1
    simp only [bandTile, if_true, Equiv.swap_apply_left, L, H]
    split_ifs <;> ext <;> simp only <;> ring
  by_cases h2 : p = hiIdx c.gen
  · refine ⟨_, _, _, _, fun j => ?_, .inr (.inl ⟨h2, rfl, rfl, rfl, rfl⟩)⟩
    subst h2
    simp only [bandTile, if_true, if_neg h1, Equiv.swap_apply_right, L, H]
    split_ifs <;> ext <;> simp only <;> ring
  · refine ⟨_, _, _, _, fun j => ?_, .inr (.inr ⟨h1, h2, rfl, rfl, rfl, rfl, ?_⟩)⟩
    · simp only [bandTile, if_neg h1, if_neg h2, Equiv.swap_apply_of_ne_of_ne h1 h2, lvl]
      split_ifs <;> ext <;> simp only <;> ring
    · have a1 : p.val ≠ c.gen.val := fun h => h1 (Fin.ext h)
      have a2 : p.val ≠ c.gen.val + 1 := fun h => h2 (Fin.ext h)
      rcases (by omega : p.val + 1 ≤ c.gen.val ∨ c.gen.val + 2 ≤ p.val) with h | h
      · left; exact_mod_cast h
      · right; exact_mod_cast h

/-- Two strands of a letter do not change sides. -/
private lemma letter_side (c : BraidCrossing n) {p q : Fin n} (hpq : p ≠ q) (j : ℕ) :
    0 ≤ (((wordTile [c]).pos p j).1 - ((wordTile [c]).pos q j).1) * (((wordTile [c]).pos p (j + 1)).1 - ((wordTile [c]).pos q (j + 1)).1) := by
  obtain ⟨r0, r1, r2, rz, hr, hr'⟩ := letter_cases c p
  obtain ⟨s0, s1, s2, sz, hs, hs'⟩ := letter_cases c q
  rw [hr, hs, hr, hs]
  rcases hr' with ⟨e, rfl, rfl, rfl, -⟩ | ⟨e, rfl, rfl, rfl, -⟩ | ⟨-, -, rfl, rfl, rfl, -, h⟩ <;>
    rcases hs' with ⟨e', rfl, rfl, rfl, -⟩ | ⟨e', rfl, rfl, rfl, -⟩ | ⟨-, -, rfl, rfl, rfl, -, h'⟩
  all_goals first
    | exact absurd (e.trans e'.symm) hpq
    | (rcases j with _ | _ | j <;> simp
       <;> first
         | exact mul_self_nonneg _
         | nlinarith
         | (rcases h with h | h <;> nlinarith)
         | (rcases h' with h' | h' <;> nlinarith))

/-- Two strands of a letter have a common `y` only at the crossing. -/
private lemma letter_meet (c : BraidCrossing n) {p q : Fin n} (hpq : p ≠ q) {j : ℕ}
    (h : ((wordTile [c]).pos p j).1 = ((wordTile [c]).pos q j).1) :
    (p = loIdx c.gen ∧ q = hiIdx c.gen ∧ ((wordTile [c]).pos p j).2 = sg c ∧ ((wordTile [c]).pos q j).2 = -sg c) ∨
      (p = hiIdx c.gen ∧ q = loIdx c.gen ∧ ((wordTile [c]).pos p j).2 = -sg c ∧ ((wordTile [c]).pos q j).2 = sg c) := by
  obtain ⟨r0, r1, r2, rz, hr, hr'⟩ := letter_cases c p
  obtain ⟨s0, s1, s2, sz, hs, hs'⟩ := letter_cases c q
  have hv : (p.val : ℝ) ≠ q.val := fun h => hpq (Fin.ext (by exact_mod_cast h))
  rw [hr, hs] at h ⊢
  rcases hr' with ⟨e, rfl, rfl, rfl, rfl⟩ | ⟨e, rfl, rfl, rfl, rfl⟩ | ⟨-, -, rfl, rfl, rfl, -, k⟩ <;>
    rcases hs' with ⟨e', rfl, rfl, rfl, rfl⟩ | ⟨e', rfl, rfl, rfl, rfl⟩ | ⟨-, -, rfl, rfl, rfl, -, k'⟩
  · exact absurd (e.trans e'.symm) hpq
  · refine .inl ⟨e, e', ?_⟩
    rcases j with _ | _ | j <;> simp at h ⊢
  · exfalso; rcases j with _ | _ | j <;> simp at h <;> rcases k' with k' | k' <;> first | linarith | (have h := congrArg (Nat.cast (R := ℝ)) h; linarith)
  · refine .inr ⟨e, e', ?_⟩
    rcases j with _ | _ | j <;> simp at h ⊢
  · exact absurd (e.trans e'.symm) hpq
  · exfalso; rcases j with _ | _ | j <;> simp at h <;> rcases k' with k' | k' <;> first | linarith | (have h := congrArg (Nat.cast (R := ℝ)) h; linarith)
  · exfalso; rcases j with _ | _ | j <;> simp at h <;> rcases k with k | k <;> first | linarith | (have h := congrArg (Nat.cast (R := ℝ)) h; linarith)
  · exfalso; rcases j with _ | _ | j <;> simp at h <;> rcases k with k | k <;> first | linarith | (have h := congrArg (Nat.cast (R := ℝ)) h; linarith)
  · exfalso; rcases j with _ | _ | j <;> simp at h <;> exact hpq (Fin.ext h)

/-- Two strands of a letter that are not both in the crossing keep their order. -/
private lemma letter_order (c : BraidCrossing n) {p q : Fin n} (hpq : p < q) (h : ¬ (p = loIdx c.gen ∧ q = hiIdx c.gen)) (j : ℕ) :
    ((wordTile [c]).pos q j).1 < ((wordTile [c]).pos p j).1 := by
  obtain ⟨r0, r1, r2, rz, hr, hr'⟩ := letter_cases c p
  obtain ⟨s0, s1, s2, sz, hs, hs'⟩ := letter_cases c q
  have hv : (p.val : ℝ) + 1 ≤ q.val := by exact_mod_cast hpq
  have L : ((loIdx c.gen).val : ℝ) = c.gen.val := rfl
  have H : ((hiIdx c.gen).val : ℝ) = c.gen.val + 1 := by show ((c.gen.val + 1 : ℕ) : ℝ) = _; push_cast; ring
  rw [hr, hs]
  rcases hr' with ⟨e, rfl, rfl, rfl, rfl⟩ | ⟨e, rfl, rfl, rfl, rfl⟩ | ⟨-, -, rfl, rfl, rfl, -, k⟩ <;>
    rcases hs' with ⟨e', rfl, rfl, rfl, rfl⟩ | ⟨e', rfl, rfl, rfl, rfl⟩ | ⟨-, -, rfl, rfl, rfl, -, k'⟩
  · exact absurd (e.trans e'.symm) hpq.ne
  · exact absurd ⟨e, e'⟩ h
  · rw [e, L] at hv
    rcases j with _ | _ | j <;>
      simp only [reduceIte, Nat.zero_add, one_ne_zero, Nat.add_eq_zero_iff, and_false, Nat.add_eq_right] <;> rcases k' with k' | k' <;> linarith
  · rw [e, e', L, H] at hv; linarith
  · exact absurd (e.trans e'.symm) hpq.ne
  · rw [e, H] at hv
    rcases j with _ | _ | j <;>
      simp only [reduceIte, Nat.zero_add, one_ne_zero, Nat.add_eq_zero_iff, and_false, Nat.add_eq_right] <;> rcases k' with k' | k' <;> linarith
  · rw [e', L] at hv
    rcases j with _ | _ | j <;>
      simp only [reduceIte, Nat.zero_add, one_ne_zero, Nat.add_eq_zero_iff, and_false, Nat.add_eq_right] <;> rcases k with k | k <;> linarith
  · rw [e', H] at hv
    rcases j with _ | _ | j <;>
      simp only [reduceIte, Nat.zero_add, one_ne_zero, Nat.add_eq_zero_iff, and_false, Nat.add_eq_right] <;> rcases k with k | k <;> linarith
  · rcases j with _ | _ | j <;>
      simp only [reduceIte, Nat.zero_add, one_ne_zero, Nat.add_eq_zero_iff, and_false, Nat.add_eq_right] <;> linarith

private lemma letter_z (c : BraidCrossing n) (p : Fin n) (j : ℕ) :
    ((wordTile [c]).pos p j).2 = 0 ∨ (p = loIdx c.gen ∧ ((wordTile [c]).pos p j).2 = sg c) ∨
      (p = hiIdx c.gen ∧ ((wordTile [c]).pos p j).2 = -sg c) := by
  obtain ⟨r0, r1, r2, rz, hr, hr'⟩ := letter_cases c p
  rw [hr]
  rcases j with _ | _ | j
  · exact .inl rfl
  · rcases hr' with ⟨e, -, -, -, rfl⟩ | ⟨e, -, -, -, rfl⟩ | ⟨-, -, -, -, -, rfl, -⟩
    exacts [.inr (.inl ⟨e, rfl⟩), .inr (.inr ⟨e, rfl⟩), .inl rfl]
  · exact .inl rfl

lemma sg_or (c : BraidCrossing n) : sg c = 1 ∨ sg c = -1 := by unfold sg; split_ifs; exacts [.inl rfl, .inr rfl]

/-- A single letter: the pair crosses, or one of the pair passes over a strand. -/
theorem over_letter (c : BraidCrossing n) {a b : Fin n} (hab : a ≠ b) {e : ℝ}
    (h : (a = loIdx c.gen ∧ b = hiIdx c.gen ∧ e = sg c) ∨
      (a = loIdx c.gen ∧ sg c = 1 ∧ b ≠ loIdx c.gen ∧ b ≠ hiIdx c.gen) ∨
      (b = hiIdx c.gen ∧ sg c = -1 ∧ a ≠ loIdx c.gen ∧ a ≠ hiIdx c.gen)) : (wordTile [c]).Over a b e := by
  have ne : ∀ {d p : Fin n}, d = a ∨ d = b → p ≠ a → p ≠ b → d ≠ p := by
    rintro d p (rfl | rfl) h1 h2; exacts [h1.symm, h2.symm]
  have hne := loIdx_ne_hiIdx c.gen
  refine ⟨fun p h1 h2 j => ?_, fun p p' h1 h2 h3 h4 hp j => letter_order c hp ?_ j, fun d hd p h1 h2 j => letter_side c (ne hd h1 h2) j,
    fun d hd p h1 h2 j hj => ?_, letter_side c hab, fun j hj => ?_, fun d _ j => ?_⟩
  · rcases letter_z c p j with h0 | ⟨k, h0⟩ | ⟨k, h0⟩ <;> rw [h0]
    · rcases h with ⟨r, -⟩ | ⟨r, -⟩ | ⟨-, r, -⟩
      exacts [absurd (k.trans r.symm) h1, absurd (k.trans r.symm) h1, by rw [r]; norm_num]
    · rcases h with ⟨-, r, -⟩ | ⟨-, r, -⟩ | ⟨r, -⟩
      exacts [absurd (k.trans r.symm) h2, by rw [r]; norm_num, absurd (k.trans r.symm) h2]
  · rintro ⟨k, k'⟩
    rcases h with ⟨r, -⟩ | ⟨r, -⟩ | ⟨r, -⟩
    exacts [h1 (k.trans r.symm), h1 (k.trans r.symm), h4 (k'.trans r.symm)]
  · rcases letter_meet c (ne hd h1 h2) hj with ⟨k, k', z, z'⟩ | ⟨k, k', z, z'⟩ <;> rw [z, z']
    · rcases h with ⟨-, r, -⟩ | ⟨-, r, -⟩ | ⟨r, -⟩
      exacts [absurd (k'.trans r.symm) h2, by rw [r]; norm_num, absurd (k'.trans r.symm) h2]
    · rcases h with ⟨r, -⟩ | ⟨r, -⟩ | ⟨-, r, -⟩
      exacts [absurd (k'.trans r.symm) h1, absurd (k'.trans r.symm) h1, by rw [r]; norm_num]
  · rcases letter_meet c hab hj with ⟨k, k', z, z'⟩ | ⟨k, k', z, z'⟩
    · rw [z, z']
      rcases h with ⟨-, -, r⟩ | ⟨-, -, -, r⟩ | ⟨-, -, r, -⟩
      · rw [r]; rcases sg_or c with q | q <;> rw [q] <;> norm_num
      · exact absurd k' r
      · exact absurd k r
    · exfalso; rcases h with ⟨r, -⟩ | ⟨r, -⟩ | ⟨r, -⟩
      exacts [hne (r.symm.trans k), hne (r.symm.trans k), hne (k'.symm.trans r)]
  · rcases letter_z c d j with h0 | ⟨-, h0⟩ | ⟨-, h0⟩ <;> rw [h0] <;> rcases sg_or c with q | q <;> (try rw [q]) <;> norm_num

/-- **The word of a band** between the positions `g` and `g + d + 1`, with the sign `e` of its crossing. -/
def bandWord (e : Bool) : (d g : ℕ) → g + d + 1 < n → BraidWord n
  | 0, g, h => [⟨⟨g, by omega⟩, e⟩]
  | d + 1, g, h => [⟨⟨g, by omega⟩, true⟩] ++ (bandWord e d (g + 1) (by omega) ++ [⟨⟨g, by omega⟩, false⟩])

lemma length_bandWord (e : Bool) (d : ℕ) : ∀ (g : ℕ) (h : g + d + 1 < n), (bandWord e d g h).length = 2 * d + 1 := by
  induction d with
  | zero => intro g h; rfl
  | succ d ih => intro g h; simp only [bandWord, List.length_append, ih, List.length_singleton]; ring

/-- **The word of a band exchanges its two strands**, which pass over all the others. -/
theorem over_bandWord (e : Bool) (d : ℕ) : ∀ (g : ℕ) (h : g + d + 1 < n),
    endPerm (bandWord e d g h) = Equiv.swap ⟨g, by omega⟩ ⟨g + d + 1, h⟩ ∧
      (wordTile (bandWord e d g h)).Over ⟨g, by omega⟩ ⟨g + d + 1, h⟩ (if e then 1 else -1) := by
  induction d with
  | zero =>
    intro g h
    exact ⟨endPerm_single _, over_letter _ (fun h => by simp at h) (.inl ⟨rfl, rfl, rfl⟩)⟩
  | succ d ih =>
    intro g h
    obtain ⟨i1, i2⟩ := ih (g + 1) (by omega)
    set A : Fin n := ⟨g, by omega⟩ with hA
    set B : Fin n := ⟨g + 1, by omega⟩ with hB
    have hC : (⟨g + 1 + d + 1, by omega⟩ : Fin n) = ⟨g + (d + 1) + 1, h⟩ := Fin.ext (by simp only; omega)
    rw [hC] at i1 i2
    set C : Fin n := ⟨g + (d + 1) + 1, h⟩ with hC
    have AB : A ≠ B := fun h => by simp [hA, hB] at h
    have AC : A ≠ C := fun h => by simp [hA, hC] at h; omega
    have BC : B ≠ C := fun h => by simp [hB, hC] at h
    have l1 : crossingSwap (⟨⟨g, by omega⟩, true⟩ : BraidCrossing n) = Equiv.swap A B := rfl
    have l2 : crossingSwap (⟨⟨g, by omega⟩, false⟩ : BraidCrossing n) = Equiv.swap A B := rfl
    refine ⟨?_, ?_⟩
    · show endPerm ([_] ++ (_ ++ [_])) = _
      rw [endPerm_append, endPerm_append, endPerm_single, endPerm_single, i1, l1, l2]
      rw [Equiv.swap_comm A B, Equiv.swap_comm B C, Equiv.swap_mul_swap_mul_swap BC.symm AC.symm]
    · show (wordTile ([_] ++ (_ ++ [_]))).Over _ _ _
      rw [wordTile_append, wordTile_append]
      have p1 : (wordTile [(⟨⟨g, by omega⟩, true⟩ : BraidCrossing n)]).perm = Equiv.swap A B := endPerm_single _
      have p2 : (wordTile (bandWord e d (g + 1) (by omega))).perm = Equiv.swap B C := i1
      refine (over_letter ⟨⟨g, by omega⟩, true⟩ AC (.inr (.inl ⟨rfl, rfl, AC.symm, BC.symm⟩))).mul ?_
      rw [p1, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne AC.symm BC.symm]
      refine i2.mul ?_
      rw [p2, Equiv.swap_apply_left, Equiv.swap_apply_right]
      exact over_letter ⟨⟨g, by omega⟩, false⟩ BC.symm (.inr (.inr ⟨rfl, rfl, AC.symm, BC.symm⟩))

end QOU.MathlibExt.PL
