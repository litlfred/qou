import MathlibExt.LinkDiagramTurnSlide

/-!
# Braid words as codes, level by level

A braid word on `m + 1` strands is read as a code one level at a time. A *row* is a labelling
`Fin (m + 1) → E` of the strands at one height; the letter `(i, b)` between the rows `top` and
`bot` gives one crossing of the strands `i` and `i + 1` and a join for every other strand.
`wc w ρ` is the code of the word `w` with its rows labelled by `ρ 0, ρ 1, …`.

This is the layer on which Markov moves become Reidemeister moves (`LinkDiagramMarkov`, later
sections): the letters of a word are composed by adding codes, and the rows between two letters
are the edges that a local move renames.
-/

namespace PLDiagram

namespace Markov

open Code TurnSlide

universe u

set_option autoImplicit false

variable {E : Type u} {m : ℕ}

/-- The crossing of the letter `(i, b)` between the rows `top` and `bot`, as in `letterCrossing`. -/
def lx (i : Fin m) (b : Bool) (top bot : Fin (m + 1) → E) : Crossing E :=
  if b then ⟨top i.succ, bot i.castSucc, top i.castSucc, bot i.succ, true⟩
  else ⟨top i.castSucc, bot i.succ, top i.succ, bot i.castSucc, false⟩

/-- The strands that the letter `i` does not touch. -/
def others (i : Fin m) : Multiset (Fin (m + 1)) :=
  (Finset.univ.filter fun p : Fin (m + 1) => p ≠ i.castSucc ∧ p ≠ i.succ).val

/-- The joins of the strands not touched by the letter `i`. -/
def lj (i : Fin m) (top bot : Fin (m + 1) → E) : Multiset (E × E × ℤ) :=
  (others i).map fun p => (top p, bot p, 0)

/-- The code of one letter between two rows. -/
def lc (x : Fin m × Bool) (top bot : Fin (m + 1) → E) : Code E :=
  cd {lx x.1 x.2 top bot} (lj x.1 top bot)

/-- The joins of all strands from one row to the next, with `t` turns each. -/
def ic (t : ℤ) (top bot : Fin (m + 1) → E) : Code E :=
  cd 0 ((Finset.univ.val : Multiset (Fin (m + 1))).map fun p => (top p, bot p, t))

/-- Shift a sequence of rows. -/
def sh (ρ : ℕ → Fin (m + 1) → E) (n : ℕ) : ℕ → Fin (m + 1) → E := fun k => ρ (n + k)

/-- The code of a word with its rows labelled by `ρ`. -/
def wc : List (Fin m × Bool) → (ℕ → Fin (m + 1) → E) → Code E
  | [], _ => cd 0 0
  | x :: w, ρ => lc x (ρ 0) (ρ 1) + wc w (sh ρ 1)

/-- The closure of a word: its code, and the arcs from the bottom row back to the top, with one turn
each. -/
def clo (w : List (Fin m × Bool)) (ρ : ℕ → Fin (m + 1) → E) : Code E :=
  wc w ρ + ic 1 (ρ w.length) (ρ 0)

theorem sh_sh (ρ : ℕ → Fin (m + 1) → E) (a b : ℕ) : sh (sh ρ a) b = sh ρ (a + b) := by
  funext k; simp [sh, Nat.add_assoc]

theorem sh_zero (ρ : ℕ → Fin (m + 1) → E) : sh ρ 0 = ρ := by funext k; simp [sh]

theorem wc_append (u v : List (Fin m × Bool)) (ρ : ℕ → Fin (m + 1) → E) :
    wc (u ++ v) ρ = wc u ρ + wc v (sh ρ u.length) := by
  induction u generalizing ρ with
  | nil => simp only [List.nil_append, wc, List.length_nil, sh_zero]; exact code_ext (by simp [cd]) (by simp [cd])
  | cons x u ih =>
    simp only [List.cons_append, wc, ih, sh_sh, List.length_cons]
    rw [Nat.add_comm 1]
    exact code_ext (by simp [add_assoc]) (by simp [add_assoc])

/-! ### Relabelling the inner rows -/

theorem lc_map {F : Type u} (f : E → F) (x : Fin m × Bool) (top bot : Fin (m + 1) → E) :
    (lc x top bot).map f = lc x (f ∘ top) (f ∘ bot) := by
  obtain ⟨i, b⟩ := x
  refine code_ext ?_ ?_
  · cases b <;> simp [lc, lx, cd, Code.map, Crossing.map]
  · simp [lc, lj, cd, Code.map, Multiset.map_map, Function.comp_def, Prod.map]

theorem ic_map {F : Type u} (f : E → F) (t : ℤ) (top bot : Fin (m + 1) → E) :
    (ic t top bot).map f = ic t (f ∘ top) (f ∘ bot) := by
  refine code_ext ?_ ?_ <;> simp [ic, cd, Code.map, Multiset.map_map, Function.comp_def, Prod.map]

theorem map_add {F : Type u} (f : E → F) (D D' : Code E) : (D + D').map f = D.map f + D'.map f := by
  refine code_ext ?_ ?_ <;> simp [Code.map, Multiset.map_add]

theorem wc_map {F : Type u} (f : E → F) (w : List (Fin m × Bool)) (ρ : ℕ → Fin (m + 1) → E) :
    (wc w ρ).map f = wc w (fun k => f ∘ ρ k) := by
  induction w generalizing ρ with
  | nil => exact code_ext (by simp [wc, cd, Code.map]) (by simp [wc, cd, Code.map])
  | cons x w ih => rw [wc, wc, map_add, lc_map, ih]; rfl

/-- The rows `0, …, n` of `ρ` are injective, and the inner rows `1, …, n - 1` do not occur in `R`. -/
structure Rows (R : Code E) (ρ : ℕ → Fin (m + 1) → E) (n : ℕ) : Prop where
  inj : ∀ k k' p p', k ≤ n → k' ≤ n → ρ k p = ρ k' p' → k = k' ∧ p = p'
  fresh : ∀ k p, 0 < k → k < n → ¬ R.Occurs (ρ k p)

theorem occurs_lc {x : Fin m × Bool} {top bot : Fin (m + 1) → E} {e : E} (h : (lc x top bot).Occurs e) :
    ∃ p, e = top p ∨ e = bot p := by
  obtain ⟨i, b⟩ := x
  rcases h with ⟨c, hc, hm⟩ | ⟨j, hj, hm⟩
  · simp only [lc, cd, Multiset.mem_singleton] at hc; subst hc
    cases b <;> simp only [lx, Crossing.Mentions] at hm <;>
      rcases hm with h | h | h | h <;> exact ⟨_, by tauto⟩
  · simp only [lc, cd, lj, Multiset.mem_map] at hj
    obtain ⟨p, _, rfl⟩ := hj
    exact ⟨p, by tauto⟩

theorem occurs_wc {w : List (Fin m × Bool)} {ρ : ℕ → Fin (m + 1) → E} {e : E} (h : (wc w ρ).Occurs e) :
    ∃ k p, k ≤ w.length ∧ e = ρ k p := by
  induction w generalizing ρ with
  | nil => rcases h with ⟨_, h, _⟩ | ⟨_, h, _⟩ <;> simp [wc, cd] at h
  | cons x w ih =>
    rw [wc, occurs_add] at h
    rcases h with h | h
    · obtain ⟨p, hp | hp⟩ := occurs_lc h
      exacts [⟨0, p, by simp, hp⟩, ⟨1, p, by simp, hp⟩]
    · obtain ⟨k, p, hk, rfl⟩ := ih h
      exact ⟨1 + k, p, by simp [List.length_cons]; omega, rfl⟩

/-- The inner row and strand of an edge, if it is one. -/
def idx (ρ : ℕ → Fin (m + 1) → E) (n : ℕ) [DecidableEq E] (x : E) : Option (Fin n × Fin (m + 1)) :=
  ((List.finRange n) ×ˢ (List.finRange (m + 1))).find? fun kp => decide (0 < kp.1.val ∧ ρ kp.1 kp.2 = x)

theorem idx_some [DecidableEq E] {ρ : ℕ → Fin (m + 1) → E} {n : ℕ} {x : E} {kp : Fin n × Fin (m + 1)}
    (h : idx ρ n x = some kp) : 0 < kp.1.val ∧ ρ kp.1 kp.2 = x := by
  have := List.find?_some h
  simpa using this

theorem idx_none [DecidableEq E] {ρ : ℕ → Fin (m + 1) → E} {n : ℕ} {x : E} (h : idx ρ n x = none)
    (k : ℕ) (p : Fin (m + 1)) (hk : 0 < k) (hkn : k < n) : ρ k p ≠ x := by
  intro e
  have := List.find?_eq_none.1 h (⟨k, hkn⟩, p) (by simp [List.mem_product])
  simp [hk, e] at this

theorem wc_congr (w : List (Fin m × Bool)) {ρ σ : ℕ → Fin (m + 1) → E}
    (h : ∀ k ≤ w.length, ρ k = σ k) : wc w ρ = wc w σ := by
  induction w generalizing ρ σ with
  | nil => rfl
  | cons x w ih =>
    simp only [List.length_cons] at h
    rw [wc, wc, h 0 (by omega), h 1 (by omega)]
    exact congrArg _ (ih fun k hk => h (1 + k) (by omega))

variable [DecidableEq E]

theorem idx_inner {R : Code E} {ρ : ℕ → Fin (m + 1) → E} {n : ℕ} (h : Rows R ρ n) {k : ℕ} (p : Fin (m + 1))
    (hk : 0 < k) (hkn : k < n) : idx ρ n (ρ k p) = some (⟨k, hkn⟩, p) := by
  cases e : idx ρ n (ρ k p) with
  | none => exact absurd rfl (idx_none e k p hk hkn)
  | some kp =>
    obtain ⟨h1, h2⟩ := idx_some e
    obtain ⟨hk', hp'⟩ := h.inj _ _ _ _ kp.1.2.le hkn.le h2
    obtain ⟨⟨k₀, hk₀⟩, p₀⟩ := kp
    simp only at hk' hp'; subst hk' hp'; rfl

theorem idx_bd {R : Code E} {ρ : ℕ → Fin (m + 1) → E} {n : ℕ} (h : Rows R ρ n) {k : ℕ} (p : Fin (m + 1))
    (hk : k = 0 ∨ k = n) : idx ρ n (ρ k p) = none := by
  cases e : idx ρ n (ρ k p) with
  | none => rfl
  | some kp =>
    obtain ⟨h1, h2⟩ := idx_some e
    have := (h.inj _ _ _ _ kp.1.2.le (by omega) h2).1
    omega

/-- Send the inner edges of `ρ` to their row and strand. -/
def toG (ρ : ℕ → Fin (m + 1) → E) (n : ℕ) (x : E) : E ⊕ ULift.{u} (Fin n × Fin (m + 1)) :=
  match idx ρ n x with
  | some kp => .inr ⟨kp⟩
  | none => .inl x

theorem toG_injective (ρ : ℕ → Fin (m + 1) → E) (n : ℕ) : Function.Injective (toG ρ n) := by
  intro x y hxy
  unfold toG at hxy
  cases ex : idx ρ n x <;> cases ey : idx ρ n y <;> simp only [ex, ey, Sum.inl.injEq, Sum.inr.injEq,
    reduceCtorEq, ULift.up.injEq] at hxy
  · exact hxy
  · subst hxy; exact (idx_some ex).2.symm.trans (idx_some ey).2

/-- The canonical inner rows. -/
def canon (ρ : ℕ → Fin (m + 1) → E) (n : ℕ) (k : ℕ) (p : Fin (m + 1)) : E ⊕ ULift.{u} (Fin n × Fin (m + 1)) :=
  if hk : 0 < k ∧ k < n then .inr ⟨(⟨k, hk.2⟩, p)⟩ else .inl (ρ k p)

theorem map_toG {R : Code E} {w : List (Fin m × Bool)} {ρ : ℕ → Fin (m + 1) → E} (h : Rows R ρ w.length) :
    (R + wc w ρ).map (toG ρ w.length) = R.map Sum.inl + wc w (canon ρ w.length) := by
  rw [map_add, wc_map]
  congr 1
  · refine Code.map_congr_occurs _ _ _ fun e he => ?_
    unfold toG
    cases ex : idx ρ w.length e with
    | none => rfl
    | some kp => exact absurd (((idx_some ex).2) ▸ he) (h.fresh _ _ (idx_some ex).1 kp.1.2)
  · refine wc_congr w fun k hk => funext fun p => ?_
    simp only [Function.comp_apply, canon, toG]
    split_ifs with hk'
    · rw [idx_inner h p hk'.1 hk'.2]
    · rw [idx_bd h p (by omega)]

/-- **The inner rows can be relabelled**: two labellings of the rows of a word that agree on the
first and the last row and are fresh inside give Reidemeister equivalent codes. -/
theorem relabel [Fintype E] {R : Code E} {w : List (Fin m × Bool)} {ρ ρ' : ℕ → Fin (m + 1) → E}
    (h : Rows R ρ w.length) (h' : Rows R ρ' w.length) (h0 : ρ' 0 = ρ 0) (hn : ρ' w.length = ρ w.length) :
    ReidemeisterEquiv ⟨E, R + wc w ρ⟩ ⟨E, R + wc w ρ'⟩ := by
  have e1 := ReidemeisterEquiv.of_move (Move.embed ⟨_, toG_injective ρ w.length⟩ (R + wc w ρ))
  have e2 := ReidemeisterEquiv.of_move (Move.embed ⟨_, toG_injective ρ' w.length⟩ (R + wc w ρ'))
  refine e1.trans (ReidemeisterEquiv.trans ?_ e2.symm)
  have key : (R + wc w ρ).map (toG ρ w.length) = (R + wc w ρ').map (toG ρ' w.length) := by
    rw [map_toG h, map_toG h']
    congr 1
    refine wc_congr w fun k hk => funext fun p => ?_
    simp only [canon]
    split_ifs with hk'
    · rfl
    · rcases (show k = 0 ∨ k = w.length by omega) with rfl | rfl
      · rw [h0]
      · rw [hn]
  exact key ▸ ReidemeisterEquiv.refl _

end Markov

end PLDiagram
