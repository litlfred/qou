import MathlibExt.LinkDiagramTurnSlide
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.FreeMonoid.Basic
import Mathlib.GroupTheory.Congruence.Defs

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

/-- The joins of all strands from one row to the next, with `t` turns each. -/
def ic (t : ℤ) (top bot : Fin (m + 1) → E) : Code E :=
  cd 0 ((Finset.univ.val : Multiset (Fin (m + 1))).map fun p => (top p, bot p, t))

/-- The code of one level between two rows: a letter, or `none` for a level with no crossing. -/
def lc : Option (Fin m × Bool) → (Fin (m + 1) → E) → (Fin (m + 1) → E) → Code E
  | some x, top, bot => cd {lx x.1 x.2 top bot} (lj x.1 top bot)
  | none, top, bot => ic 0 top bot

/-- Shift a sequence of rows. -/
def sh (ρ : ℕ → Fin (m + 1) → E) (n : ℕ) : ℕ → Fin (m + 1) → E := fun k => ρ (n + k)

/-- The code of a word with its rows labelled by `ρ`. -/
def wc : List (Option (Fin m × Bool)) → (ℕ → Fin (m + 1) → E) → Code E
  | [], _ => cd 0 0
  | x :: w, ρ => lc x (ρ 0) (ρ 1) + wc w (sh ρ 1)

/-- The closure of a word: its code, and the arcs from the bottom row back to the top, with one turn
each. -/
def clo (w : List (Option (Fin m × Bool))) (ρ : ℕ → Fin (m + 1) → E) : Code E :=
  wc w ρ + ic 1 (ρ w.length) (ρ 0)

theorem sh_sh (ρ : ℕ → Fin (m + 1) → E) (a b : ℕ) : sh (sh ρ a) b = sh ρ (a + b) := by
  funext k; simp [sh, Nat.add_assoc]

theorem sh_zero (ρ : ℕ → Fin (m + 1) → E) : sh ρ 0 = ρ := by funext k; simp [sh]

theorem wc_append (u v : List (Option (Fin m × Bool))) (ρ : ℕ → Fin (m + 1) → E) :
    wc (u ++ v) ρ = wc u ρ + wc v (sh ρ u.length) := by
  induction u generalizing ρ with
  | nil => simp only [List.nil_append, wc, List.length_nil, sh_zero]; exact code_ext (by simp [cd, ← Multiset.singleton_add] <;> abel) (by simp [cd, ← Multiset.singleton_add] <;> abel)
  | cons x u ih =>
    simp only [List.cons_append, wc, ih, sh_sh, List.length_cons]
    rw [Nat.add_comm 1]
    exact code_ext (by simp [add_assoc]) (by simp [add_assoc])

/-! ### Relabelling the inner rows -/

theorem ic_map {F : Type u} (f : E → F) (t : ℤ) (top bot : Fin (m + 1) → E) :
    (ic t top bot).map f = ic t (f ∘ top) (f ∘ bot) := by
  refine code_ext ?_ ?_ <;> simp [ic, cd, Code.map, Function.comp_def, Prod.map]

theorem lc_map {F : Type u} (f : E → F) (x : Option (Fin m × Bool)) (top bot : Fin (m + 1) → E) :
    (lc x top bot).map f = lc x (f ∘ top) (f ∘ bot) := by
  rcases x with _ | ⟨i, b⟩
  · exact ic_map f 0 top bot
  refine code_ext ?_ ?_
  · cases b <;> simp [lc, lx, cd, Code.map, Crossing.map]
  · simp [lc, lj, cd, Code.map, Multiset.map_map, Function.comp_def, Prod.map]

theorem map_add {F : Type u} (f : E → F) (D D' : Code E) : (D + D').map f = D.map f + D'.map f := by
  refine code_ext ?_ ?_ <;> simp [Code.map, Multiset.map_add]

theorem wc_map {F : Type u} (f : E → F) (w : List (Option (Fin m × Bool))) (ρ : ℕ → Fin (m + 1) → E) :
    (wc w ρ).map f = wc w (fun k => f ∘ ρ k) := by
  induction w generalizing ρ with
  | nil => exact code_ext (by simp [wc, cd, Code.map]) (by simp [wc, cd, Code.map])
  | cons x w ih => rw [wc, wc, map_add, lc_map, ih]; rfl

/-- The rows `0, …, n` of `ρ` are injective, and the inner rows `1, …, n - 1` do not occur in `R`. -/
structure Rows (R : Code E) (ρ : ℕ → Fin (m + 1) → E) (n : ℕ) : Prop where
  inj : ∀ k k' p p', k ≤ n → k' ≤ n → ρ k p = ρ k' p' → k = k' ∧ p = p'
  fresh : ∀ k p, 0 < k → k < n → ¬ R.Occurs (ρ k p)

theorem occurs_lc {x : Option (Fin m × Bool)} {top bot : Fin (m + 1) → E} {e : E} (h : (lc x top bot).Occurs e) :
    ∃ p, e = top p ∨ e = bot p := by
  rcases x with _ | ⟨i, b⟩
  · rcases h with ⟨_, h, _⟩ | ⟨j, hj, hm⟩
    · simp [lc, ic, cd] at h
    · simp only [lc, ic, cd, Multiset.mem_map] at hj
      obtain ⟨p, _, rfl⟩ := hj
      exact ⟨p, by tauto⟩
  rcases h with ⟨c, hc, hm⟩ | ⟨j, hj, hm⟩
  · simp only [lc, cd, Multiset.mem_singleton] at hc; subst hc
    cases b <;> simp only [lx, Crossing.Mentions] at hm <;>
      rcases hm with h | h | h | h <;> exact ⟨_, by tauto⟩
  · simp only [lc, cd, lj, Multiset.mem_map] at hj
    obtain ⟨p, _, rfl⟩ := hj
    exact ⟨p, by tauto⟩

theorem occurs_wc {w : List (Option (Fin m × Bool))} {ρ : ℕ → Fin (m + 1) → E} {e : E} (h : (wc w ρ).Occurs e) :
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

theorem wc_congr (w : List (Option (Fin m × Bool))) {ρ σ : ℕ → Fin (m + 1) → E}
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

theorem map_toG {R : Code E} {w : List (Option (Fin m × Bool))} {ρ : ℕ → Fin (m + 1) → E} (h : Rows R ρ w.length) :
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
theorem relabel [Fintype E] {R : Code E} {w : List (Option (Fin m × Bool))} {ρ ρ' : ℕ → Fin (m + 1) → E}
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

/-! ### Contracting the joins of a row -/

/-- Rename `mid p` to `bot p` for the strands `p ∈ S`. -/
def rn (S : List (Fin (m + 1))) (mid bot : Fin (m + 1) → E) (x : E) : E :=
  match S.find? fun p => decide (mid p = x) with
  | some p => bot p
  | none => x

/-- A join between `mid p` and `bot p`, in either direction. -/
def jn (dir : Bool) (mid bot : Fin (m + 1) → E) (p : Fin (m + 1)) : E × E × ℤ :=
  if dir then (mid p, bot p, 0) else (bot p, mid p, 0)

theorem rn_cons (p : Fin (m + 1)) (S : List (Fin (m + 1))) (mid bot : Fin (m + 1) → E) (x : E) :
    rn (p :: S) mid bot x = if mid p = x then bot p else rn S mid bot x := by
  unfold rn; by_cases h : mid p = x <;> simp [List.find?_cons, h]

theorem rn_of_not_mem {S : List (Fin (m + 1))} {mid bot : Fin (m + 1) → E} {x : E}
    (h : ∀ q ∈ S, mid q ≠ x) : rn S mid bot x = x := by
  induction S with
  | nil => rfl
  | cons q S ih =>
    rw [rn_cons, if_neg (h q (by simp))]
    exact ih fun q' hq' => h q' (by simp [hq'])

theorem rn_mid {S : List (Fin (m + 1))} {mid bot : Fin (m + 1) → E} (hinj : ∀ p ∈ S, ∀ q ∈ S, mid p = mid q → p = q)
    {q : Fin (m + 1)} (hq : q ∈ S) : rn S mid bot (mid q) = bot q := by
  induction S with
  | nil => simp at hq
  | cons p S ih =>
    rw [rn_cons]
    split_ifs with h
    · rw [hinj p (by simp) q hq h]
    · refine ih (fun a ha b hb => hinj a (by simp [ha]) b (by simp [hb])) ?_
      rcases List.mem_cons.1 hq with rfl | hq
      · exact absurd rfl h
      · exact hq

theorem rn_cases (S : List (Fin (m + 1))) (mid bot : Fin (m + 1) → E) (x : E) :
    rn S mid bot x = x ∨ ∃ q ∈ S, rn S mid bot x = bot q := by
  induction S with
  | nil => exact .inl rfl
  | cons q S ih =>
    rw [rn_cons]
    split_ifs
    · exact .inr ⟨q, by simp, rfl⟩
    · rcases ih with h | ⟨q', hq', h⟩
      · exact .inl h
      · exact .inr ⟨q', by simp [hq'], h⟩

omit [DecidableEq E] in
theorem occurs_map_of {F : Type u} (f : E → F) {D : Code E} {e : E} (h : D.Occurs e) :
    (D.map f).Occurs (f e) := by
  rcases h with ⟨x, hx, hm⟩ | ⟨j, hj, hm⟩
  · refine .inl ⟨x.map f, Multiset.mem_map_of_mem _ hx, ?_⟩
    rcases hm with h | h | h | h <;> simp [Crossing.map, Crossing.Mentions, h]
  · refine .inr ⟨Prod.map f (Prod.map f id) j, Multiset.mem_map_of_mem _ hj, ?_⟩
    rcases hm with h | h <;> simp [h]

/-- **Contract the joins of a row**: joins between `mid p` and `bot p` for `p ∈ S`, where `mid p`
occurs in `K` but not in `R`, are removed by renaming `mid p` to `bot p` in `K`. -/
theorem absorbRow [Fintype E] (R K : Code E) (dir : Bool) (S : List (Fin (m + 1))) (hS : S.Nodup)
    (mid bot : Fin (m + 1) → E) (hinj : ∀ p ∈ S, ∀ q ∈ S, mid p = mid q → p = q)
    (hmb : ∀ p ∈ S, ∀ q ∈ S, mid p ≠ bot q) (hR : ∀ p ∈ S, ¬ R.Occurs (mid p))
    (hK : ∀ p ∈ S, K.Occurs (mid p)) :
    ReidemeisterEquiv ⟨E, R + K + cd 0 (S.map (jn dir mid bot))⟩ ⟨E, R + K.map (rn S mid bot)⟩ := by
  induction S generalizing R with
  | nil =>
    have : K.map (rn [] mid bot) = K := by
      have : rn [] mid bot = id := funext fun x => rfl
      rw [this, Code.map_id]
    rw [this]; exact .of_eq (.refl _) (code_ext (by simp [cd, ← Multiset.singleton_add] <;> abel) (by simp [cd, ← Multiset.singleton_add] <;> abel)) rfl
  | cons p S ih =>
    simp only [List.nodup_cons] at hS
    simp only [List.mem_cons, forall_eq_or_imp] at hinj hmb hR hK
    have ih' := ih (R + cd 0 {jn dir mid bot p}) hS.2
      (fun a ha b hb => hinj.2 a ha |>.2 b hb) (fun a ha b hb => (hmb.2 a ha).2 b hb)
      (fun q hq h => by
        rw [occurs_add] at h
        rcases h with h | ⟨_, h, _⟩ | ⟨j, hj, hm⟩
        · exact hR.2 q hq h
        · simp [cd] at h
        · simp only [cd, Multiset.mem_singleton] at hj; subst hj
          unfold jn at hm
          have hne : mid q ≠ mid p := fun e => hS.1 (hinj.2 q hq |>.1 e ▸ hq)
          cases dir <;> simp at hm <;> rcases hm with hm | hm
          · exact (hmb.2 q hq).1 hm.symm
          · exact hne hm.symm
          · exact hne hm.symm
          · exact (hmb.2 q hq).1 hm.symm)
      hK.2
    refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq ih' (code_ext (by simp [cd, ← Multiset.singleton_add] <;> abel)
      (by simp [cd, ← Multiset.singleton_add] <;> abel)) rfl) ?_
    have hp : ∀ q ∈ S, mid q ≠ mid p := fun q hq e => hS.1 (hinj.2 q hq |>.1 e ▸ hq)
    have key := absorb R (K.map (rn S mid bot)) (bot p) (mid p) (hmb.1.1) hR.1
      (by rw [← rn_of_not_mem (bot := bot) hp]; exact occurs_map_of _ hK.1)
      {jn dir mid bot p} (by cases dir <;> simp [jn])
    refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq key (code_ext (by simp [cd, ← Multiset.singleton_add] <;> abel)
      (by simp [cd, ← Multiset.singleton_add] <;> abel)) rfl) (ReidemeisterEquiv.of_eq (.refl _) rfl ?_)
    rw [Code.map_map]
    congr 1
    refine Code.map_congr_occurs _ _ _ fun x _ => ?_
    simp only [Function.comp_apply]
    rw [rn_cons]
    by_cases hx' : mid p = x
    · subst hx'; rw [rn_of_not_mem hp, Function.update_self, if_pos rfl]
    · rw [if_neg hx']
      refine Function.update_of_ne ?_ _ _
      rcases rn_cases S mid bot x with h | ⟨q, hq, h⟩
      · rw [h]; exact Ne.symm hx'
      · rw [h]; exact Ne.symm (hmb.1.2 q hq)

/-! ### Local equivalence of words -/

theorem lc_occurs_top (x : Option (Fin m × Bool)) (top bot : Fin (m + 1) → E) (p : Fin (m + 1)) :
    (lc x top bot).Occurs (top p) := by
  rcases x with _ | ⟨i, b⟩
  · exact .inr ⟨(top p, bot p, 0), Multiset.mem_map.2 ⟨p, Finset.mem_univ_val _, rfl⟩, .inl rfl⟩
  by_cases hp : p = i.castSucc ∨ p = i.succ
  · refine .inl ⟨lx i b top bot, by simp [lc, cd], ?_⟩
    rcases hp with rfl | rfl <;> cases b <;> simp [lx, Crossing.Mentions]
  · push_neg at hp
    refine .inr ⟨(top p, bot p, 0), ?_, .inl rfl⟩
    simp only [lc, cd, lj, others, Multiset.mem_map, Finset.mem_val, Finset.mem_filter, Finset.mem_univ,
      true_and]
    exact ⟨p, hp, rfl⟩

theorem lc_occurs_bot (x : Option (Fin m × Bool)) (top bot : Fin (m + 1) → E) (p : Fin (m + 1)) :
    (lc x top bot).Occurs (bot p) := by
  rcases x with _ | ⟨i, b⟩
  · exact .inr ⟨(top p, bot p, 0), Multiset.mem_map.2 ⟨p, Finset.mem_univ_val _, rfl⟩, .inr rfl⟩
  by_cases hp : p = i.castSucc ∨ p = i.succ
  · refine .inl ⟨lx i b top bot, by simp [lc, cd], ?_⟩
    rcases hp with rfl | rfl <;> cases b <;> simp [lx, Crossing.Mentions]
  · push_neg at hp
    refine .inr ⟨(top p, bot p, 0), ?_, .inr rfl⟩
    simp only [lc, cd, lj, others, Multiset.mem_map, Finset.mem_val, Finset.mem_filter, Finset.mem_univ,
      true_and]
    exact ⟨p, hp, rfl⟩

theorem ic_eq (t : ℤ) (top bot : Fin (m + 1) → E) :
    ic t top bot = cd 0 ↑((List.finRange (m + 1)).map fun p => (top p, bot p, t)) := by
  simp only [ic, Fin.univ_val_map, List.ofFn_eq_map]

/-- Two words are **locally equivalent** if, in every context and for all labellings of their rows
that share the first and the last row, their codes are Reidemeister equivalent. -/
def Loc (w w' : List (Option (Fin m × Bool))) : Prop :=
  ∀ (E : Type u) [Fintype E] [DecidableEq E] (R : Code E) (ρ ρ' : ℕ → Fin (m + 1) → E),
    Rows R ρ w.length → Rows R ρ' w'.length → ρ' 0 = ρ 0 → ρ' w'.length = ρ w.length →
    ReidemeisterEquiv ⟨E, R + wc w ρ⟩ ⟨E, R + wc w' ρ'⟩

/-- An empty level before a letter goes. -/
theorem loc_none_left (x : Option (Fin m × Bool)) : Loc.{u} [none, x] [x] := by
  intro E _ _ R ρ ρ' h h' h0 h1
  simp only [List.length_cons, List.length_nil] at h h' h1
  have key := absorbRow R (lc x (ρ 1) (ρ 2)) false (List.finRange (m + 1)) (List.nodup_finRange _)
    (ρ 1) (ρ 0) (fun p _ q _ e => (h.inj 1 1 p q (by omega) (by omega) e).2)
    (fun p _ q _ e => by have := (h.inj 1 0 p q (by omega) (by omega) e).1; omega)
    (fun p _ => h.fresh 1 p (by omega) (by omega)) (fun p _ => lc_occurs_top _ _ _ p)
  refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq key ?_ rfl) (ReidemeisterEquiv.of_eq (.refl _) rfl ?_)
  · have e : wc [none, x] ρ = ic 0 (ρ 0) (ρ 1) + (lc x (ρ 1) (ρ 2) + cd 0 0) := rfl
    have ej : (List.finRange (m + 1)).map (jn false (ρ 1) (ρ 0)) =
        (List.finRange (m + 1)).map fun p => (ρ 0 p, ρ 1 p, 0) := by simp [jn]
    rw [e, ic_eq, ej]
    refine code_ext ?_ ?_ <;> simp only [add_xs, add_js, cd, add_zero, zero_add] <;> abel
  · have e : wc [x] ρ' = lc x (ρ' 0) (ρ' 1) + cd 0 0 := rfl
    rw [e, h0, h1, lc_map]
    have e1 : (rn (List.finRange (m + 1)) (ρ 1) (ρ 0)) ∘ ρ 1 = ρ 0 := funext fun p =>
      rn_mid (fun p _ q _ e => (h.inj 1 1 p q (by omega) (by omega) e).2) (List.mem_finRange p)
    have e2 : (rn (List.finRange (m + 1)) (ρ 1) (ρ 0)) ∘ ρ 2 = ρ 2 := funext fun p =>
      rn_of_not_mem fun q _ e => by have := (h.inj 1 2 q p (by omega) (by omega) e).1; omega
    rw [e1, e2]
    exact code_ext (by simp [cd]) (by simp [cd])

/-- An empty level after a letter goes. -/
theorem loc_none_right (x : Option (Fin m × Bool)) : Loc.{u} [x, none] [x] := by
  intro E _ _ R ρ ρ' h h' h0 h1
  simp only [List.length_cons, List.length_nil] at h h' h1
  have key := absorbRow R (lc x (ρ 0) (ρ 1)) true (List.finRange (m + 1)) (List.nodup_finRange _)
    (ρ 1) (ρ 2) (fun p _ q _ e => (h.inj 1 1 p q (by omega) (by omega) e).2)
    (fun p _ q _ e => by have := (h.inj 1 2 p q (by omega) (by omega) e).1; omega)
    (fun p _ => h.fresh 1 p (by omega) (by omega)) (fun p _ => lc_occurs_bot _ _ _ p)
  refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq key ?_ rfl) (ReidemeisterEquiv.of_eq (.refl _) rfl ?_)
  · have e : wc [x, none] ρ = lc x (ρ 0) (ρ 1) + (ic 0 (ρ 1) (ρ 2) + cd 0 0) := rfl
    have ej : (List.finRange (m + 1)).map (jn true (ρ 1) (ρ 2)) =
        (List.finRange (m + 1)).map fun p => (ρ 1 p, ρ 2 p, 0) := by simp [jn]
    rw [e, ic_eq, ej]
    refine code_ext ?_ ?_ <;> simp only [add_xs, add_js, cd, add_zero, zero_add] <;> abel
  · have e : wc [x] ρ' = lc x (ρ' 0) (ρ' 1) + cd 0 0 := rfl
    rw [e, h0, h1, lc_map]
    have e1 : (rn (List.finRange (m + 1)) (ρ 1) (ρ 2)) ∘ ρ 1 = ρ 2 := funext fun p =>
      rn_mid (fun p _ q _ e => (h.inj 1 1 p q (by omega) (by omega) e).2) (List.mem_finRange p)
    have e2 : (rn (List.finRange (m + 1)) (ρ 1) (ρ 2)) ∘ ρ 0 = ρ 0 := funext fun p =>
      rn_of_not_mem fun q _ e => by have := (h.inj 1 0 q p (by omega) (by omega) e).1; omega
    rw [e1, e2]
    exact code_ext (by simp [cd]) (by simp [cd])

/-- The two crossings of a letter and its inverse form a parallel bigon, which `r2par` removes. -/
theorem r2_step [Fintype E] (R : Code E) (J : Multiset (E × E × ℤ)) (i : Fin m) (s : Bool)
    (T M B : Fin (m + 1) → E) (hM : ¬ (R + cd 0 J).Occurs (M i.castSucc))
    (hM' : ¬ (R + cd 0 J).Occurs (M i.succ)) (hne : M i.castSucc ≠ M i.succ)
    (hbd : ∀ x ∈ ({T i.castSucc, B i.castSucc, T i.succ, B i.succ} : Set E),
      x ≠ M i.castSucc ∧ x ≠ M i.succ) :
    ReidemeisterEquiv ⟨E, R + cd {lx i s T M} J + cd {lx i (!s) M B} 0⟩
      ⟨E, R + cd 0 J + cd 0 {(T i.castSucc, B i.castSucc, 0), (T i.succ, B i.succ, 0)}⟩ := by
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq] at hbd
  cases s
  · have mv := Move.r2par (R + cd 0 J) (T i.succ) (B i.succ) (T i.castSucc) (B i.castSucc)
      (M i.castSucc) (M i.succ) false hM hM' hne (by
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq]
        exact ⟨hbd.2.2.1, hbd.2.2.2, hbd.1, hbd.2.1⟩)
    refine (ReidemeisterEquiv.of_move mv).symm.of_eq ?_ ?_
    · refine code_ext ?_ ?_ <;> simp [cd, ofXs, ofJs, bigonPar, lx, ← Multiset.singleton_add] <;> abel
    · refine code_ext ?_ ?_ <;> simp [cd, ofXs, ofJs, ← Multiset.singleton_add] <;> try abel
  · have mv := Move.r2par (R + cd 0 J) (T i.castSucc) (B i.castSucc) (T i.succ) (B i.succ)
      (M i.succ) (M i.castSucc) true hM' hM hne.symm (by
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq]
        exact ⟨⟨hbd.1.2, hbd.1.1⟩, ⟨hbd.2.1.2, hbd.2.1.1⟩, ⟨hbd.2.2.1.2, hbd.2.2.1.1⟩,
          ⟨hbd.2.2.2.2, hbd.2.2.2.1⟩⟩)
    refine (ReidemeisterEquiv.of_move mv).symm.of_eq ?_ ?_
    · refine code_ext ?_ ?_ <;> simp [cd, ofXs, ofJs, bigonPar, lx, ← Multiset.singleton_add] <;> abel
    · refine code_ext ?_ ?_ <;> simp [cd, ofXs, ofJs, ← Multiset.singleton_add] <;> try abel

omit [DecidableEq E] in
theorem mem_others {i : Fin m} {p : Fin (m + 1)} : p ∈ others i ↔ p ≠ i.castSucc ∧ p ≠ i.succ := by
  simp [others]

/-- The strands that a letter does not touch, as a list. -/
def othersL (i : Fin m) : List (Fin (m + 1)) :=
  (List.finRange (m + 1)).filter fun p => decide (p ≠ i.castSucc ∧ p ≠ i.succ)

omit [DecidableEq E] in
theorem others_eq (i : Fin m) : others i = ↑(othersL i) := by
  refine Multiset.Nodup.ext (Finset.nodup _) (Multiset.coe_nodup.2 ((List.nodup_finRange _).filter _)) |>.2 ?_
  intro p; simp [others, othersL]

omit [DecidableEq E] in
theorem mem_othersL {i : Fin m} {p : Fin (m + 1)} : p ∈ othersL i ↔ p ≠ i.castSucc ∧ p ≠ i.succ := by
  simp [othersL]

omit [DecidableEq E] in
theorem lj_eq (i : Fin m) (top bot : Fin (m + 1) → E) :
    lj i top bot = ↑((othersL i).map fun p => (top p, bot p, (0 : ℤ))) := by
  rw [lj, others_eq, Multiset.map_coe]

omit [DecidableEq E] in
/-- All strands: those the letter does not touch, and its two. -/
theorem univ_split (i : Fin m) (f : Fin (m + 1) → E × E × ℤ) :
    (Finset.univ.val : Multiset (Fin (m + 1))).map f = (others i).map f + {f i.castSucc, f i.succ} := by
  have hne : i.castSucc ≠ i.succ := fun e => by simp [Fin.ext_iff] at e
  have h2 : (Finset.univ.val : Multiset (Fin (m + 1))).filter (fun p => ¬ (p ≠ i.castSucc ∧ p ≠ i.succ)) =
      {i.castSucc, i.succ} := by
    refine Multiset.Nodup.ext (Multiset.Nodup.filter _ (Finset.nodup _)) ?_ |>.2 ?_
    · simp [hne]
    · intro p; simp only [Multiset.mem_filter, Finset.mem_val, Finset.mem_univ, true_and,
        Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton]; tauto
  have : (Finset.univ.val : Multiset (Fin (m + 1))) = others i + {i.castSucc, i.succ} := by
    rw [← h2, others, Finset.filter_val, Multiset.filter_add_not]
  rw [this, Multiset.map_add]; simp

/-- **A letter and its inverse cancel** (Reidemeister II). -/
theorem loc_cancel (i : Fin m) (s : Bool) : Loc.{u} [some (i, s), some (i, !s)] [none] := by
  intro E _ _ R ρ ρ' h h' h0 h1
  simp only [List.length_cons, List.length_nil] at h h' h1
  set T := ρ 0; set M := ρ 1; set B := ρ 2
  have inj : ∀ k k' p p', k ≤ 2 → k' ≤ 2 → ρ k p = ρ k' p' → k = k' ∧ p = p' := h.inj
  have hMM : ∀ p q, M p = M q → p = q := fun p q e => (inj 1 1 p q (by omega) (by omega) e).2
  have hMB : ∀ p q, M p ≠ B q := fun p q e => by have := (inj 1 2 p q (by omega) (by omega) e).1; omega
  have hMT : ∀ p q, M p ≠ T q := fun p q e => by have := (inj 1 0 p q (by omega) (by omega) e).1; omega
  have hfr : ∀ p, ¬ R.Occurs (M p) := fun p => h.fresh 1 p (by omega) (by omega)
  set S := othersL i
  set K : Code E := cd {lx i s T M} (lj i T M) + cd {lx i (!s) M B} 0
  have hK : ∀ p ∈ S, K.Occurs (M p) := fun p hp => .inr ⟨(T p, M p, 0), by
    simp only [K, add_js, cd, add_zero, lj_eq]
    exact Multiset.mem_coe.2 (List.mem_map.2 ⟨p, hp, rfl⟩), .inr rfl⟩
  have key := absorbRow R K true S ((List.nodup_finRange _).filter _) M B (fun p _ q _ e => hMM p q e)
    (fun p _ q _ => hMB p q) (fun p _ => hfr p) hK
  set f := rn S M B
  have fT : ∀ p, f (T p) = T p := fun p => rn_of_not_mem fun q _ e => hMT q p e
  have fB : ∀ p, f (B p) = B p := fun p => rn_of_not_mem fun q _ e => hMB q p e
  have fM : ∀ p ∈ S, f (M p) = B p := fun p hp => rn_mid (fun a _ b _ e => hMM a b e) hp
  have fM' : ∀ p, p ∉ S → f (M p) = M p := fun p hp => rn_of_not_mem fun q hq e => hp (hMM q p e ▸ hq)
  have hcs : i.castSucc ∉ S := fun h => (mem_othersL.1 h).1 rfl
  have hsc : i.succ ∉ S := fun h => (mem_othersL.1 h).2 rfl
  have e1 : R + wc [some (i, s), some (i, !s)] ρ = R + K + cd 0 ↑(S.map (jn true M B)) := by
    have : wc [some (i, s), some (i, !s)] ρ =
        cd {lx i s T M} (lj i T M) + (cd {lx i (!s) M B} (lj i M B) + cd 0 0) := rfl
    rw [this, lj_eq i M B]
    have ej : S.map (jn true M B) = S.map fun p => (M p, B p, (0 : ℤ)) := by simp [jn]
    rw [ej]
    refine code_ext ?_ ?_ <;> simp [K, cd] <;> abel
  have e2 : K.map f = cd {lx i s T M} (lj i T B) + cd {lx i (!s) M B} 0 := by
    have lxm : ∀ (b : Bool) (U V : Fin (m + 1) → E), (∀ p, f (U p) = U p) →
        f (V i.castSucc) = V i.castSucc → f (V i.succ) = V i.succ →
        (lx i b U V).map f = lx i b U V := by
      intro b U V hU h1 h2; cases b <;> simp [lx, Crossing.map, hU, h1, h2]
    refine code_ext ?_ ?_
    · simp only [K, map_add, Code.map, cd, add_xs]
      rw [Multiset.map_add, Multiset.map_singleton, Multiset.map_singleton, lxm s T M fT (fM' _ hcs) (fM' _ hsc)]
      rw [show (lx i (!s) M B).map f = lx i (!s) M B by
        cases s <;> simp [lx, Crossing.map, fB, fM' _ hcs, fM' _ hsc]]
    · simp only [K, map_add, Code.map, cd, add_js, Multiset.map_zero, add_zero, lj_eq, Multiset.map_coe,
        List.map_map]
      congr 1
      refine List.map_congr_left fun p hp => ?_
      simp [Prod.map, fT, fM p hp]
  refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq key e1 rfl) ?_
  rw [e2]
  have hJ : ∀ p, ¬ (R + cd 0 (lj i T B)).Occurs (M p) := by
    intro p hp
    rw [occurs_add] at hp
    rcases hp with hp | ⟨_, hx, _⟩ | ⟨j, hj, hm⟩
    · exact hfr p hp
    · simp [cd] at hx
    · simp only [cd, lj, Multiset.mem_map] at hj
      obtain ⟨q, _, rfl⟩ := hj
      rcases hm with hm | hm
      · exact hMT p q hm.symm
      · exact hMB p q hm.symm
  have st := r2_step R (lj i T B) i s T M B (hJ _) (hJ _) (fun e => by
      have := hMM _ _ e; simp [Fin.ext_iff] at this) (by
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq]
    exact ⟨⟨fun e => hMT _ _ e.symm, fun e => hMT _ _ e.symm⟩, ⟨fun e => hMB _ _ e.symm, fun e => hMB _ _ e.symm⟩,
      ⟨fun e => hMT _ _ e.symm, fun e => hMT _ _ e.symm⟩, ⟨fun e => hMB _ _ e.symm, fun e => hMB _ _ e.symm⟩⟩)
  refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq st (code_ext (by simp [cd, ← Multiset.singleton_add] <;> abel)
    (by simp [cd, ← Multiset.singleton_add] <;> abel)) rfl)
    (ReidemeisterEquiv.of_eq (.refl _) rfl ?_)
  have : wc [none] ρ' = ic 0 (ρ' 0) (ρ' 1) + cd 0 0 := rfl
  rw [this, h0, h1, ic]
  refine code_ext (by simp [cd]) ?_
  simp only [add_js, cd, add_zero, zero_add, univ_split i, lj]
  simp [add_assoc]

/-- The strands that neither of two letters touches. -/
def others2 (i j : Fin m) : Multiset (Fin (m + 1)) :=
  (Finset.univ.filter fun p : Fin (m + 1) =>
    p ≠ i.castSucc ∧ p ≠ i.succ ∧ p ≠ j.castSucc ∧ p ≠ j.succ).val

omit [DecidableEq E] in
theorem others2_comm (i j : Fin m) : others2 i j = others2 j i := by
  unfold others2; congr 1; ext p; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; tauto

/-- **Two letters on disjoint strands, normal form**: two levels whose letters touch disjoint
strands are equivalent to both crossings between the outer rows, and joins for the other strands. -/
theorem far_nf [Fintype E] (R : Code E) (i j : Fin m) (b c : Bool)
    (hij : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) (T M B : Fin (m + 1) → E)
    (hMM : ∀ p q, M p = M q → p = q) (hMB : ∀ p q, M p ≠ B q) (hMT : ∀ p q, M p ≠ T q)
    (hfr : ∀ p, ¬ R.Occurs (M p)) :
    ReidemeisterEquiv ⟨E, R + lc (some (i, b)) T M + lc (some (j, c)) M B⟩
      ⟨E, R + cd {lx i b T B, lx j c T B} ((others2 i j).map fun p => (T p, B p, 0))⟩ := by
  have d1 : i.castSucc ≠ j.castSucc := fun e => by simp [Fin.ext_iff] at e; omega
  have d2 : i.castSucc ≠ j.succ := fun e => by simp [Fin.ext_iff] at e; omega
  have d3 : i.succ ≠ j.castSucc := fun e => by simp [Fin.ext_iff] at e; omega
  have d4 : i.succ ≠ j.succ := fun e => by simp [Fin.ext_iff] at e; omega
  -- contract the joins of the second level
  set S := othersL j
  set K : Code E := cd {lx i b T M} (lj i T M) + cd {lx j c M B} 0
  have hK : ∀ p ∈ S, K.Occurs (M p) := by
    intro p hp
    by_cases hpi : p = i.castSucc ∨ p = i.succ
    · refine .inl ⟨lx i b T M, by simp [K, cd], ?_⟩
      rcases hpi with rfl | rfl <;> cases b <;> simp [lx, Crossing.Mentions]
    · push_neg at hpi
      refine .inr ⟨(T p, M p, 0), ?_, .inr rfl⟩
      simp only [K, add_js, cd, add_zero, lj_eq]
      exact Multiset.mem_coe.2 (List.mem_map.2 ⟨p, mem_othersL.2 hpi, rfl⟩)
  have key := absorbRow R K true S ((List.nodup_finRange _).filter _) M B (fun p _ q _ e => hMM p q e)
    (fun p _ q _ => hMB p q) (fun p _ => hfr p) hK
  set f := rn S M B
  have fT : ∀ p, f (T p) = T p := fun p => rn_of_not_mem fun q _ e => hMT q p e
  have fB : ∀ p, f (B p) = B p := fun p => rn_of_not_mem fun q _ e => hMB q p e
  have fM : ∀ p ∈ S, f (M p) = B p := fun p hp => rn_mid (fun a _ b _ e => hMM a b e) hp
  have fM' : ∀ p, p ∉ S → f (M p) = M p := fun p hp => rn_of_not_mem fun q hq e => hp (hMM q p e ▸ hq)
  have hjc : j.castSucc ∉ S := fun h => (mem_othersL.1 h).1 rfl
  have hjs : j.succ ∉ S := fun h => (mem_othersL.1 h).2 rfl
  have hic : i.castSucc ∈ S := mem_othersL.2 ⟨d1, d2⟩
  have his : i.succ ∈ S := mem_othersL.2 ⟨d3, d4⟩
  have e1 : R + lc (some (i, b)) T M + lc (some (j, c)) M B = R + K + cd 0 ↑(S.map (jn true M B)) := by
    have ej : S.map (jn true M B) = S.map fun p => (M p, B p, (0 : ℤ)) := by simp [jn]
    simp only [lc]
    rw [ej, lj_eq j M B]
    refine code_ext ?_ ?_
    · simp [K, cd, ← Multiset.singleton_add]; abel
    · simp only [K, cd, add_js, add_zero, S, add_assoc]
  have split : others i = others2 i j + {j.castSucc, j.succ} := by
    have h2 : (others i).filter (fun p => ¬ (p ≠ j.castSucc ∧ p ≠ j.succ)) = {j.castSucc, j.succ} := by
      refine Multiset.Nodup.ext (Multiset.Nodup.filter _ (Finset.nodup _)) ?_ |>.2 ?_
      · simp [show j.castSucc ≠ j.succ from fun e => by simp [Fin.ext_iff] at e]
      · intro p
        simp only [Multiset.mem_filter, mem_others, Multiset.insert_eq_cons, Multiset.mem_cons,
          Multiset.mem_singleton]
        constructor
        · intro h; tauto
        · rintro (rfl | rfl) <;> simp_all [Ne.symm d1, Ne.symm d2, Ne.symm d3, Ne.symm d4]
    refine (Multiset.filter_add_not (fun p => p ≠ j.castSucc ∧ p ≠ j.succ) (others i)).symm.trans ?_
    rw [h2]
    congr 1
    unfold others others2
    rw [Finset.filter_val, Finset.filter_val, Multiset.filter_filter]
    congr 1; ext p; tauto
  have e2 : K.map f = cd {lx i b T B} ((others2 i j).map fun p => (T p, B p, 0)) +
      (cd {lx j c M B} 0 + cd 0 {(T j.castSucc, M j.castSucc, 0), (T j.succ, M j.succ, 0)}) := by
    refine code_ext ?_ ?_
    · simp only [K, map_add, Code.map, cd, add_xs, Multiset.map_add, Multiset.map_singleton, add_zero]
      congr 1
      · cases b <;> simp [lx, Crossing.map, fT, fM _ hic, fM _ his]
      · cases c <;> simp [lx, Crossing.map, fB, fM' _ hjc, fM' _ hjs]
    · simp only [K, map_add, Code.map, cd, add_js, Multiset.map_zero, add_zero, zero_add, lj, split,
        Multiset.map_add, Multiset.map_map]
      congr 1
      · refine Multiset.map_congr rfl fun p hp => ?_
        have : p ∈ S := by
          simp only [others2, Finset.mem_val, Finset.mem_filter, Finset.mem_univ, true_and] at hp
          exact mem_othersL.2 ⟨hp.2.2.1, hp.2.2.2⟩
        simp [Prod.map, fT, fM p this]
      · simp [Prod.map, fT, fM' _ hjc, fM' _ hjs]
  refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq key e1 rfl) ?_
  rw [e2]
  set R2 := R + cd {lx i b T B} ((others2 i j).map fun p => (T p, B p, 0))
  set S2 : List (Fin (m + 1)) := [j.castSucc, j.succ]
  have hjne : j.castSucc ≠ j.succ := fun e => by simp [Fin.ext_iff] at e
  have hR2 : ∀ p ∈ S2, ¬ R2.Occurs (M p) := by
    intro p _ hp
    rw [occurs_add] at hp
    rcases hp with hp | ⟨x, hx, hm⟩ | ⟨jj, hj, hm⟩
    · exact hfr p hp
    · simp only [cd, Multiset.mem_singleton] at hx; subst hx
      cases b <;> simp only [lx, Crossing.Mentions] at hm <;>
        rcases hm with hm | hm | hm | hm <;> first | exact hMT _ _ hm.symm | exact hMB _ _ hm.symm
    · simp only [cd, Multiset.mem_map] at hj
      obtain ⟨q, _, rfl⟩ := hj
      rcases hm with hm | hm
      · exact hMT p q hm.symm
      · exact hMB p q hm.symm
  have hK2 : ∀ p ∈ S2, (cd {lx j c M B} 0 : Code E).Occurs (M p) := by
    intro p hp
    simp only [S2, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hp
    refine .inl ⟨lx j c M B, by simp [cd], ?_⟩
    rcases hp with rfl | rfl <;> cases c <;> simp [lx, Crossing.Mentions]
  have key2 := absorbRow R2 (cd {lx j c M B} 0) false S2 (by simp [S2, hjne]) M T
    (fun p _ q _ e => hMM p q e) (fun p _ q _ => hMT p q) hR2 hK2
  refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq key2 ?_ rfl) (ReidemeisterEquiv.of_eq (.refl _) rfl ?_)
  · refine code_ext ?_ ?_ <;> simp [R2, S2, jn, cd, ← Multiset.singleton_add] <;> abel
  · have g1 : rn S2 M T (B j.castSucc) = B j.castSucc :=
      rn_of_not_mem fun q _ e => hMB q _ e
    have g2 : rn S2 M T (B j.succ) = B j.succ := rn_of_not_mem fun q _ e => hMB q _ e
    have g3 : rn S2 M T (M j.castSucc) = T j.castSucc :=
      rn_mid (fun a _ b _ e => hMM a b e) (by simp [S2])
    have g4 : rn S2 M T (M j.succ) = T j.succ := rn_mid (fun a _ b _ e => hMM a b e) (by simp [S2])
    refine code_ext ?_ ?_
    · simp only [R2, Code.map, cd, add_xs, Multiset.map_singleton, add_zero]
      rw [show (lx j c M B).map (rn S2 M T) = lx j c T B by cases c <;> simp [lx, Crossing.map, g1, g2, g3, g4]]
      simp [← Multiset.singleton_add]; abel
    · simp [R2, Code.map, cd]

/-- **Letters on disjoint strands commute.** -/
theorem loc_far (i j : Fin m) (b c : Bool) (hij : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    Loc.{u} [some (i, b), some (j, c)] [some (j, c), some (i, b)] := by
  intro E _ _ R ρ ρ' h h' h0 h1
  simp only [List.length_cons, List.length_nil] at h h' h1
  have rw1 : ∀ (σ : ℕ → Fin (m + 1) → E) (x y : Option (Fin m × Bool)),
      R + wc [x, y] σ = R + lc x (σ 0) (σ 1) + lc y (σ 1) (σ 2) := fun σ x y =>
    code_ext (by simp [wc, sh, cd, add_assoc]) (by simp [wc, sh, cd, add_assoc])
  have facts : ∀ (σ : ℕ → Fin (m + 1) → E), Rows R σ 2 →
      (∀ p q, σ 1 p = σ 1 q → p = q) ∧ (∀ p q, σ 1 p ≠ σ 2 q) ∧ (∀ p q, σ 1 p ≠ σ 0 q) ∧
        ∀ p, ¬ R.Occurs (σ 1 p) := fun σ hσ =>
    ⟨fun p q e => (hσ.inj 1 1 p q (by omega) (by omega) e).2,
      fun p q e => by have := (hσ.inj 1 2 p q (by omega) (by omega) e).1; omega,
      fun p q e => by have := (hσ.inj 1 0 p q (by omega) (by omega) e).1; omega,
      fun p => hσ.fresh 1 p (by omega) (by omega)⟩
  obtain ⟨a1, a2, a3, a4⟩ := facts ρ h
  obtain ⟨b1, b2, b3, b4⟩ := facts ρ' h'
  rw [rw1, rw1]
  refine (far_nf R i j b c hij _ _ _ a1 a2 a3 a4).trans ?_
  refine ReidemeisterEquiv.trans ?_ (far_nf R j i c b hij.symm _ _ _ b1 b2 b3 b4).symm
  rw [h0, h1, others2_comm]
  exact ReidemeisterEquiv.of_eq (.refl _) rfl (code_ext (by simp [cd, ← Multiset.singleton_add]; abel) rfl)

/-! ### The braid relation -/

omit [DecidableEq E] in
theorem split_one {s : Multiset (Fin (m + 1))} (hs : s.Nodup) {q : Fin (m + 1)} (hq : q ∈ s) :
    s = s.filter (fun p => p ≠ q) + {q} := by
  refine (Multiset.filter_add_not (fun p => p ≠ q) s).symm.trans ?_
  congr 1
  refine Multiset.Nodup.ext (hs.filter _) (Multiset.nodup_singleton _) |>.2 fun p => ?_
  simp only [Multiset.mem_filter, ne_eq, not_not, Multiset.mem_singleton]
  constructor
  · exact fun h => h.2
  · rintro rfl; exact ⟨hq, rfl⟩

/-- The strands other than three consecutive ones, as a list. -/
def others3 (i j : Fin m) : List (Fin (m + 1)) :=
  (List.finRange (m + 1)).filter fun p => decide (p ≠ i.castSucc ∧ p ≠ i.succ ∧ p ≠ j.succ)

omit [DecidableEq E] in
theorem mem_others3 {i j : Fin m} {p : Fin (m + 1)} :
    p ∈ others3 i j ↔ p ≠ i.castSucc ∧ p ≠ i.succ ∧ p ≠ j.succ := by simp [others3]

omit [DecidableEq E] in
theorem others3_nodup (i j : Fin m) : (others3 i j).Nodup := (List.nodup_finRange _).filter _

omit [DecidableEq E] in
/-- The strands a letter does not touch, when the next letter is on the next strand. -/
theorem others_succ_split {i j : Fin m} (hj : j.val = i.val + 1) :
    others i = ↑(others3 i j) + {j.succ} ∧ others j = ↑(others3 i j) + {i.castSucc} := by
  have hb : j.castSucc = i.succ := Fin.ext (by simp [hj])
  constructor
  · have hq : j.succ ∈ others i := mem_others.2 ⟨fun e => by simp [Fin.ext_iff] at e; omega,
      fun e => by simp [Fin.ext_iff] at e; omega⟩
    have nd : (others i).Nodup := Finset.nodup _
    refine (split_one nd hq).trans ?_
    congr 1
    refine Multiset.Nodup.ext (nd.filter _) (Multiset.coe_nodup.2 (others3_nodup i j))
      |>.2 fun p => ?_
    simp only [Multiset.mem_filter, mem_others, Multiset.mem_coe, mem_others3]; tauto
  · have hq : i.castSucc ∈ others j := mem_others.2 ⟨fun e => by simp [Fin.ext_iff] at e; omega,
      fun e => by simp [Fin.ext_iff] at e; omega⟩
    have nd : (others j).Nodup := Finset.nodup _
    refine (split_one nd hq).trans ?_
    congr 1
    refine Multiset.Nodup.ext (nd.filter _) (Multiset.coe_nodup.2 (others3_nodup i j))
      |>.2 fun p => ?_
    simp only [Multiset.mem_filter, mem_others, Multiset.mem_coe, mem_others3, hb]; tauto

/-- Four rows `T, M₁, M₂, B` with `M₁, M₂` injective, apart from each other and from `T, B`, and
fresh in `R`. -/
structure Good4 (R : Code E) (T M₁ M₂ B : Fin (m + 1) → E) : Prop where
  i1 : ∀ p q, M₁ p = M₁ q → p = q
  i2 : ∀ p q, M₂ p = M₂ q → p = q
  d12 : ∀ p q, M₁ p ≠ M₂ q
  t1 : ∀ p q, M₁ p ≠ T q
  t2 : ∀ p q, M₂ p ≠ T q
  b1 : ∀ p q, M₁ p ≠ B q
  b2 : ∀ p q, M₂ p ≠ B q
  f1 : ∀ p, ¬ R.Occurs (M₁ p)
  f2 : ∀ p, ¬ R.Occurs (M₂ p)

theorem good4_of_rows {R : Code E} {ρ : ℕ → Fin (m + 1) → E} (h : Rows R ρ 3) :
    Good4 R (ρ 0) (ρ 1) (ρ 2) (ρ 3) where
  i1 p q e := (h.inj 1 1 p q (by omega) (by omega) e).2
  i2 p q e := (h.inj 2 2 p q (by omega) (by omega) e).2
  d12 p q e := by have := (h.inj 1 2 p q (by omega) (by omega) e).1; omega
  t1 p q e := by have := (h.inj 1 0 p q (by omega) (by omega) e).1; omega
  t2 p q e := by have := (h.inj 2 0 p q (by omega) (by omega) e).1; omega
  b1 p q e := by have := (h.inj 1 3 p q (by omega) (by omega) e).1; omega
  b2 p q e := by have := (h.inj 2 3 p q (by omega) (by omega) e).1; omega
  f1 p := h.fresh 1 p (by omega) (by omega)
  f2 p := h.fresh 2 p (by omega) (by omega)

/-- The joins from `top p` to `bot p` for the strands of `S`. -/
def js (S : Multiset (Fin (m + 1))) (top bot : Fin (m + 1) → E) : Multiset (E × E × ℤ) :=
  S.map fun p => (top p, bot p, 0)

omit [DecidableEq E] in
theorem jn_true_eq (S : List (Fin (m + 1))) (mid bot : Fin (m + 1) → E) :
    (↑(S.map (jn true mid bot)) : Multiset (E × E × ℤ)) = js ↑S mid bot := by
  simp only [js, Multiset.map_coe]; rfl

omit [DecidableEq E] in
theorem jn_false_eq (S : List (Fin (m + 1))) (mid bot : Fin (m + 1) → E) :
    (↑(S.map (jn false mid bot)) : Multiset (E × E × ℤ)) = js ↑S bot mid := by
  simp only [js, Multiset.map_coe]; rfl

theorem coe_app {α : Type*} (O : List α) (u : α) : (↑(O ++ [u]) : Multiset α) = ↑O + {u} := by
  rw [← Multiset.coe_add]; rfl

/-- **Three levels in normal form.** Three levels whose joins run along `O` and `u`, `O` and `v`,
`O` and `u`, are contracted to their three crossings and the joins from the top row to the bottom row
along `O`. -/
theorem tri_nf [Fintype E] (R : Code E) {T M₁ M₂ B : Fin (m + 1) → E} (hg : Good4 R T M₁ M₂ B)
    (u v : Fin (m + 1)) (O : List (Fin (m + 1))) (hO : O.Nodup) (hOu : u ∉ O) (hOv : v ∉ O)
    (huv : u ≠ v) (C₁ C₂ C₃ : Crossing E)
    (h2u : (cd {C₂, C₃} 0 : Code E).Occurs (M₂ u)) (h1u : (cd {C₁, C₂} 0 : Code E).Occurs (M₁ u))
    (h2v : (cd {C₃} 0 : Code E).Occurs (M₂ v)) :
    ReidemeisterEquiv ⟨E, R + cd {C₁} (js (↑O + {u}) T M₁) + cd {C₂} (js (↑O + {v}) M₁ M₂) +
        cd {C₃} (js (↑O + {u}) M₂ B)⟩
      ⟨E, R + cd 0 (js ↑O T B) + (((cd {C₁, C₂, C₃} 0 : Code E).map (rn (O ++ [u]) M₂ B)).map
        (rn (O ++ [u]) M₁ T)).map (rn [v] M₂ M₁)⟩ := by
  set S := O ++ [u]
  have hS : S.Nodup := List.nodup_append.2 ⟨hO, List.nodup_singleton _, by simpa using fun a ha (h : a = u) => hOu (h ▸ ha)⟩
  have memS : ∀ p, p ∈ S ↔ p ∈ O ∨ p = u := fun p => by simp [S]
  have hSc : (↑S : Multiset (Fin (m + 1))) = ↑O + {u} := coe_app O u
  have xs3 : ∀ x, x ∈ (cd {C₁, C₂, C₃} 0 : Code E).xs ↔ x = C₁ ∨ x = C₂ ∨ x = C₃ := fun x => by
    simp [cd]
  have hvS : v ∉ S := fun h => ((memS v).1 h).elim hOv (Ne.symm huv)
  set fA := rn S M₂ B
  set fB := rn S M₁ T
  set fC := rn [v] M₂ M₁
  have A1 : ∀ p, fA (M₁ p) = M₁ p := fun p => rn_of_not_mem fun q _ e => hg.d12 p q e.symm
  have AT : ∀ p, fA (T p) = T p := fun p => rn_of_not_mem fun q _ e => hg.t2 q p e
  have A2 : ∀ p ∈ S, fA (M₂ p) = B p := fun p hp => rn_mid (fun a _ b _ e => hg.i2 a b e) hp
  have A2' : ∀ p, p ∉ S → fA (M₂ p) = M₂ p := fun p hp =>
    rn_of_not_mem fun q hq e => hp (hg.i2 q p e ▸ hq)
  have BT : ∀ p, fB (T p) = T p := fun p => rn_of_not_mem fun q _ e => hg.t1 q p e
  have BB : ∀ p, fB (B p) = B p := fun p => rn_of_not_mem fun q _ e => hg.b1 q p e
  have B2 : ∀ p, fB (M₂ p) = M₂ p := fun p => rn_of_not_mem fun q _ e => hg.d12 q p e
  have B1 : ∀ p ∈ S, fB (M₁ p) = T p := fun p hp => rn_mid (fun a _ b _ e => hg.i1 a b e) hp
  have B1' : ∀ p, p ∉ S → fB (M₁ p) = M₁ p := fun p hp =>
    rn_of_not_mem fun q hq e => hp (hg.i1 q p e ▸ hq)
  -- contract the joins of the third level
  set K : Code E := cd {C₁, C₂, C₃} (js (↑O + {u}) T M₁ + js (↑O + {v}) M₁ M₂)
  have hK : ∀ p ∈ S, K.Occurs (M₂ p) := by
    intro p hp
    rcases (memS p).1 hp with hp | rfl
    · refine .inr ⟨(M₁ p, M₂ p, 0), ?_, .inr rfl⟩
      exact Multiset.mem_add.2 (.inr (Multiset.mem_map.2 ⟨p, Multiset.mem_add.2 (.inl (Multiset.mem_coe.2 hp)), rfl⟩))
    · rcases h2u with ⟨x, hx, hm⟩ | ⟨_, hj, _⟩
      · refine .inl ⟨x, (xs3 x).2 ?_, hm⟩
        simp only [cd, Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hx; tauto
      · simp [cd] at hj
  have keyA := absorbRow R K true S hS M₂ B (fun p _ q _ e => hg.i2 p q e) (fun p _ q _ => hg.b2 p q)
    (fun p _ => hg.f2 p) hK
  have eA : R + cd {C₁} (js (↑O + {u}) T M₁) + cd {C₂} (js (↑O + {v}) M₁ M₂) +
      cd {C₃} (js (↑O + {u}) M₂ B) = R + K + cd 0 ↑(S.map (jn true M₂ B)) := by
    rw [jn_true_eq, hSc]
    refine code_ext ?_ ?_
    · simp [K, cd, ← Multiset.singleton_add]; abel
    · simp only [K, cd, add_js, add_zero, zero_add, add_assoc]
  refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq keyA eA rfl) ?_
  -- contract the joins of the first level
  set K₂ : Code E := (cd {C₁, C₂, C₃} (js (↑O + {v}) M₁ M₂)).map fA
  have eB : K.map fA = K₂ + cd 0 ↑(S.map (jn false M₁ T)) := by
    rw [jn_false_eq, hSc]
    refine code_ext ?_ ?_
    · simp [K, K₂, Code.map, cd]
    · simp only [K, K₂, Code.map, cd, add_js, Multiset.map_add]
      rw [add_comm]; congr 1
      simp only [js, Multiset.map_map]
      refine Multiset.map_congr rfl fun p _ => ?_
      simp [Prod.map, A1, AT]
  have hK₂ : ∀ p ∈ S, K₂.Occurs (M₁ p) := by
    intro p hp
    rw [← A1 p]
    refine occurs_map_of _ ?_
    rcases (memS p).1 hp with hp | rfl
    · refine .inr ⟨(M₁ p, M₂ p, 0), ?_, .inl rfl⟩
      show _ ∈ js (↑O + {v}) M₁ M₂
      exact Multiset.mem_map.2 ⟨p, Multiset.mem_add.2 (.inl (Multiset.mem_coe.2 hp)), rfl⟩
    · rcases h1u with ⟨x, hx, hm⟩ | ⟨_, hj, _⟩
      · refine .inl ⟨x, ?_, hm⟩
        have := (xs3 x).2
        simp only [cd, Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hx this ⊢; tauto
      · simp [cd] at hj
  have keyB := absorbRow R K₂ false S hS M₁ T (fun p _ q _ e => hg.i1 p q e) (fun p _ q _ => hg.t1 p q)
    (fun p _ => hg.f1 p) hK₂
  refine ReidemeisterEquiv.trans (ReidemeisterEquiv.of_eq keyB (by rw [eB]; exact code_ext (by simp [add_assoc]) (by simp [add_assoc])) rfl) ?_
  -- contract the remaining join of the second level
  set K₃ : Code E := ((cd {C₁, C₂, C₃} 0 : Code E).map fA).map fB
  have eC : K₂.map fB = cd 0 (js ↑O T B) + (K₃ + cd 0 ↑([v].map (jn false M₂ M₁))) := by
    refine code_ext ?_ ?_
    · simp [K₂, K₃, Code.map, cd]
    · simp only [K₂, K₃, Code.map, cd, js, Multiset.map_add, Multiset.map_map, Multiset.map_zero,
        zero_add, List.map_cons, List.map_nil, Multiset.map_singleton]
      congr 1
      · refine Multiset.map_congr rfl fun p hp => ?_
        have hpS : p ∈ S := (memS p).2 (.inl (Multiset.mem_coe.1 hp))
        simp [Prod.map, A1, A2 p hpS, B1 p hpS, BB]
      · simp [Prod.map, jn, A1, A2' v hvS, B1' v hvS, B2]
  have hR3 : ¬ (R + cd 0 (js ↑O T B)).Occurs (M₂ v) := by
    intro h
    rw [occurs_add] at h
    rcases h with h | ⟨_, h, _⟩ | ⟨j, hj, hm⟩
    · exact hg.f2 v h
    · simp [cd] at h
    · simp only [cd, js, Multiset.mem_map] at hj
      obtain ⟨q, _, rfl⟩ := hj
      rcases hm with hm | hm
      · exact hg.t2 v q hm.symm
      · exact hg.b2 v q hm.symm
  have hK₃ : (K₃ : Code E).Occurs (M₂ v) := by
    rw [← B2 v, ← A2' v hvS]
    refine occurs_map_of _ (occurs_map_of _ ?_)
    rcases h2v with ⟨x, hx, hm⟩ | ⟨_, hj, _⟩
    · refine .inl ⟨x, (xs3 x).2 ?_, hm⟩
      simp only [cd, Multiset.mem_singleton] at hx; tauto
    · simp [cd] at hj
  have keyC := absorbRow (R + cd 0 (js ↑O T B)) K₃ false [v] (List.nodup_singleton _) M₂ M₁
    (fun p hp q hq _ => by simp at hp hq; rw [hp, hq]) (fun p _ q _ => hg.d12 q p |>.symm)
    (fun p hp => by simp at hp; rw [hp]; exact hR3) (fun p hp => by simp at hp; rw [hp]; exact hK₃)
  refine ReidemeisterEquiv.of_eq keyC (by rw [eC]; exact code_ext (by simp [add_assoc]) (by simp [add_assoc])) ?_
  have : (R + cd 0 (js ↑O T B)).map fC = R + cd 0 (js ↑O T B) := by
    refine Code.map_eq_self_of_occurs _ _ fun e he => ?_
    exact rn_of_not_mem fun q hq e' => hR3 (by simp at hq; rw [hq] at e'; rw [e']; exact he)
  rfl

/-! ### Renaming inner edges -/

/-- Send the names `x k` to `k`, and keep every other edge. -/
def sb {n : ℕ} (x : Fin n → E) (e : E) : E ⊕ ULift.{u} (Fin n) :=
  match (List.finRange n).find? fun k => decide (x k = e) with
  | some k => .inr ⟨k⟩
  | none => .inl e

theorem sb_injective {n : ℕ} (x : Fin n → E) : Function.Injective (sb x) := by
  intro e e' h
  unfold sb at h
  cases he : (List.finRange n).find? (fun k => decide (x k = e)) <;>
    cases he' : (List.finRange n).find? (fun k => decide (x k = e')) <;>
    simp only [he, he', Sum.inl.injEq, Sum.inr.injEq, reduceCtorEq, ULift.up.injEq] at h
  · exact h
  · subst h
    have a := List.find?_some he
    have b := List.find?_some he'
    simp only [decide_eq_true_eq] at a b
    exact a.symm.trans b

theorem sb_off {n : ℕ} {x : Fin n → E} {e : E} (h : ∀ k, x k ≠ e) : sb x e = .inl e := by
  unfold sb
  rw [List.find?_eq_none.2 fun k _ => by simpa using h k]

theorem sb_on {n : ℕ} {x : Fin n → E} (hx : Function.Injective x) (k : Fin n) : sb x (x k) = .inr ⟨k⟩ := by
  unfold sb
  cases he : (List.finRange n).find? (fun l => decide (x l = x k)) with
  | none => exact absurd (List.find?_eq_none.1 he k (List.mem_finRange k)) (by simp)
  | some l =>
    have := List.find?_some he
    simp only [decide_eq_true_eq] at this
    rw [hx this]

/-- **Inner edges can be renamed**: two codes that become equal once the names `x k` and `y k` are
both sent to `k` are Reidemeister equivalent. -/
theorem rename [Fintype E] {n : ℕ} (x y : Fin n → E) (D D' : Code E)
    (h : D.map (sb x) = D'.map (sb y)) : ReidemeisterEquiv ⟨E, D⟩ ⟨E, D'⟩ := by
  have e1 := ReidemeisterEquiv.of_move (Move.embed ⟨_, sb_injective x⟩ D)
  have e2 := ReidemeisterEquiv.of_move (Move.embed ⟨_, sb_injective y⟩ D')
  refine e1.trans (ReidemeisterEquiv.trans ?_ e2.symm)
  exact (show D.map (sb x) = D'.map (sb y) from h) ▸ ReidemeisterEquiv.refl _

/-! ### The braid relation, assembled -/

theorem fresh_rj {R : Code E} {O : Multiset (Fin (m + 1))} {T B : Fin (m + 1) → E} {e : E}
    (hR : ¬ R.Occurs e) (hT : ∀ p, T p ≠ e) (hB : ∀ p, B p ≠ e) :
    ¬ (R + cd 0 (js O T B)).Occurs e := by
  intro h
  rw [occurs_add] at h
  rcases h with h | ⟨_, h, _⟩ | ⟨j, hj, hm⟩
  · exact hR h
  · simp [cd] at h
  · simp only [cd, js, Multiset.mem_map] at hj
    obtain ⟨q, _, rfl⟩ := hj
    rcases hm with hm | hm
    · exact hT q hm
    · exact hB q hm

omit [DecidableEq E] in
theorem wc3 (R : Code E) (x y z : Option (Fin m × Bool)) (σ : ℕ → Fin (m + 1) → E) :
    R + wc [x, y, z] σ = R + lc x (σ 0) (σ 1) + lc y (σ 1) (σ 2) + lc z (σ 2) (σ 3) :=
  code_ext (by simp [wc, sh, cd, add_assoc]) (by simp [wc, sh, cd, add_assoc])

omit [DecidableEq E] in
theorem lc_some (i : Fin m) (b : Bool) (top bot : Fin (m + 1) → E) :
    lc (some (i, b)) top bot = cd {lx i b top bot} (js (others i) top bot) := rfl

theorem rn_off {S : List (Fin (m + 1))} {mid bot : Fin (m + 1) → E} {x : E} (h : ∀ q, mid q ≠ x) :
    rn S mid bot x = x := rn_of_not_mem fun q _ e => h q e

theorem rn_out {S : List (Fin (m + 1))} {mid bot : Fin (m + 1) → E} (hinj : ∀ p q, mid p = mid q → p = q)
    {p : Fin (m + 1)} (hp : p ∉ S) : rn S mid bot (mid p) = mid p :=
  rn_of_not_mem fun q hq e => hp (hinj q p e ▸ hq)

theorem rn_in {S : List (Fin (m + 1))} {mid bot : Fin (m + 1) → E} (hinj : ∀ p q, mid p = mid q → p = q)
    {p : Fin (m + 1)} (hp : p ∈ S) : rn S mid bot (mid p) = bot p :=
  rn_mid (fun a _ b _ e => hinj a b e) hp

/-- **The braid relation** `σᵢσᵢ₊₁σᵢ = σᵢ₊₁σᵢσᵢ₊₁`, by one Reidemeister III move. -/
theorem loc_braid (i j : Fin m) (hj : j.val = i.val + 1) :
    Loc.{u} [some (i, true), some (j, true), some (i, true)]
      [some (j, true), some (i, true), some (j, true)] := by
  intro E _ _ R ρ ρ' h h' h0 h1
  simp only [List.length_cons, List.length_nil] at h h' h1
  have g := good4_of_rows h
  have g' := good4_of_rows h'
  rw [h0, h1] at g'
  rw [wc3, wc3, lc_some, lc_some, lc_some, lc_some, lc_some, lc_some, h0, h1]
  set T := ρ 0
  set M₁ := ρ 1
  set M₂ := ρ 2
  set B := ρ 3
  set N₁ := ρ' 1
  set N₂ := ρ' 2
  set a := i.castSucc
  set b := i.succ
  set c := j.succ
  have hb : j.castSucc = b := Fin.ext (by simp [b, hj])
  have ea : i.castSucc = a := rfl
  have eb : i.succ = b := rfl
  have ec : j.succ = c := rfl
  have hab : a ≠ b := fun e => by simp [a, b, Fin.ext_iff] at e
  have hac : a ≠ c := fun e => by simp [a, c, Fin.ext_iff] at e; omega
  have hbc : b ≠ c := fun e => by simp [b, c, Fin.ext_iff] at e; omega
  set O := others3 i j
  have hO : O.Nodup := others3_nodup i j
  have aO : a ∉ O := fun h => (mem_others3.1 h).1 rfl
  have bO : b ∉ O := fun h => (mem_others3.1 h).2.1 rfl
  have cO : c ∉ O := fun h => (mem_others3.1 h).2.2 rfl
  obtain ⟨si, sj⟩ := others_succ_split hj
  rw [si, sj]
  -- the left side in normal form
  have nfL := tri_nf R g c a O hO cO aO hac.symm (lx i true T M₁) (lx j true M₁ M₂) (lx i true M₂ B)
    (.inl ⟨lx j true M₁ M₂, by simp [cd], by simp [lx, Crossing.Mentions, c]⟩)
    (.inl ⟨lx j true M₁ M₂, by simp [cd], by simp [lx, Crossing.Mentions, c]⟩)
    (.inl ⟨lx i true M₂ B, by simp [cd], by simp [lx, Crossing.Mentions, a]⟩)
  have cL : (((cd {lx i true T M₁, lx j true M₁ M₂, lx i true M₂ B} 0 : Code E).map
      (rn (O ++ [c]) M₂ B)).map (rn (O ++ [c]) M₁ T)).map (rn [a] M₂ M₁) =
      Code.ofXs (triL (T a) (M₁ b) (B c) (T b) (M₁ a) (B b) (T c) (M₂ b) (B a)) := by
    have A1 : ∀ p, rn (O ++ [c]) M₂ B (M₁ p) = M₁ p := fun p => rn_off fun q e => g.d12 p q e.symm
    have AT : ∀ p, rn (O ++ [c]) M₂ B (T p) = T p := fun p => rn_off fun q e => g.t2 q p e
    have AB : ∀ p, rn (O ++ [c]) M₂ B (B p) = B p := fun p => rn_off fun q e => g.b2 q p e
    have Aa : rn (O ++ [c]) M₂ B (M₂ a) = M₂ a := rn_out g.i2 (by simp [aO, hac])
    have Ab : rn (O ++ [c]) M₂ B (M₂ b) = M₂ b := rn_out g.i2 (by simp [bO, hbc])
    have Ac : rn (O ++ [c]) M₂ B (M₂ c) = B c := rn_in g.i2 (by simp)
    have BT : ∀ p, rn (O ++ [c]) M₁ T (T p) = T p := fun p => rn_off fun q e => g.t1 q p e
    have BB : ∀ p, rn (O ++ [c]) M₁ T (B p) = B p := fun p => rn_off fun q e => g.b1 q p e
    have B2 : ∀ p, rn (O ++ [c]) M₁ T (M₂ p) = M₂ p := fun p => rn_off fun q e => g.d12 q p e
    have Ba : rn (O ++ [c]) M₁ T (M₁ a) = M₁ a := rn_out g.i1 (by simp [aO, hac])
    have Bb : rn (O ++ [c]) M₁ T (M₁ b) = M₁ b := rn_out g.i1 (by simp [bO, hbc])
    have Bc : rn (O ++ [c]) M₁ T (M₁ c) = T c := rn_in g.i1 (by simp)
    have CT : ∀ p, rn [a] M₂ M₁ (T p) = T p := fun p => rn_off fun q e => g.t2 q p e
    have CB : ∀ p, rn [a] M₂ M₁ (B p) = B p := fun p => rn_off fun q e => g.b2 q p e
    have C1 : ∀ p, rn [a] M₂ M₁ (M₁ p) = M₁ p := fun p => rn_off fun q e => g.d12 p q e.symm
    have Ca : rn [a] M₂ M₁ (M₂ a) = M₁ a := rn_in g.i2 (by simp)
    have Cb : rn [a] M₂ M₁ (M₂ b) = M₂ b := rn_out g.i2 (by simp [hab.symm])
    refine code_ext ?_ rfl
    simp only [Code.map, cd, Code.ofXs, triL, lx, if_true, Multiset.insert_eq_cons, Multiset.map_cons,
      Multiset.map_singleton, Crossing.map, hb, ea, eb, ec]
    simp only [A1, AT, AB, Aa, Ab, Ac, BT, BB, B2, Ba, Bb, Bc, CT, CB, C1, Ca, Cb]
  -- the right side in normal form
  have nfR := tri_nf R g' a c O hO aO cO hac (lx j true T N₁) (lx i true N₁ N₂) (lx j true N₂ B)
    (.inl ⟨lx i true N₁ N₂, by simp [cd], by simp [lx, Crossing.Mentions, a]⟩)
    (.inl ⟨lx i true N₁ N₂, by simp [cd], by simp [lx, Crossing.Mentions, a]⟩)
    (.inl ⟨lx j true N₂ B, by simp [cd], by simp [lx, Crossing.Mentions, c]⟩)
  have cR : (((cd {lx j true T N₁, lx i true N₁ N₂, lx j true N₂ B} 0 : Code E).map
      (rn (O ++ [a]) N₂ B)).map (rn (O ++ [a]) N₁ T)).map (rn [c] N₂ N₁) =
      Code.ofXs (triR (T a) (N₂ b) (B c) (T b) (N₁ c) (B b) (T c) (N₁ b) (B a)) := by
    have A1 : ∀ p, rn (O ++ [a]) N₂ B (N₁ p) = N₁ p := fun p => rn_off fun q e => g'.d12 p q e.symm
    have AT : ∀ p, rn (O ++ [a]) N₂ B (T p) = T p := fun p => rn_off fun q e => g'.t2 q p e
    have AB : ∀ p, rn (O ++ [a]) N₂ B (B p) = B p := fun p => rn_off fun q e => g'.b2 q p e
    have Aa : rn (O ++ [a]) N₂ B (N₂ a) = B a := rn_in g'.i2 (by simp)
    have Ab : rn (O ++ [a]) N₂ B (N₂ b) = N₂ b := rn_out g'.i2 (by simp [bO, hab.symm])
    have Ac : rn (O ++ [a]) N₂ B (N₂ c) = N₂ c := rn_out g'.i2 (by simp [cO, hac.symm])
    have BT : ∀ p, rn (O ++ [a]) N₁ T (T p) = T p := fun p => rn_off fun q e => g'.t1 q p e
    have BB : ∀ p, rn (O ++ [a]) N₁ T (B p) = B p := fun p => rn_off fun q e => g'.b1 q p e
    have B2 : ∀ p, rn (O ++ [a]) N₁ T (N₂ p) = N₂ p := fun p => rn_off fun q e => g'.d12 q p e
    have Ba : rn (O ++ [a]) N₁ T (N₁ a) = T a := rn_in g'.i1 (by simp)
    have Bb : rn (O ++ [a]) N₁ T (N₁ b) = N₁ b := rn_out g'.i1 (by simp [bO, hab.symm])
    have Bc : rn (O ++ [a]) N₁ T (N₁ c) = N₁ c := rn_out g'.i1 (by simp [cO, hac.symm])
    have CT : ∀ p, rn [c] N₂ N₁ (T p) = T p := fun p => rn_off fun q e => g'.t2 q p e
    have CB : ∀ p, rn [c] N₂ N₁ (B p) = B p := fun p => rn_off fun q e => g'.b2 q p e
    have C1 : ∀ p, rn [c] N₂ N₁ (N₁ p) = N₁ p := fun p => rn_off fun q e => g'.d12 p q e.symm
    have Cb : rn [c] N₂ N₁ (N₂ b) = N₂ b := rn_out g'.i2 (by simp [hbc])
    have Cc : rn [c] N₂ N₁ (N₂ c) = N₁ c := rn_in g'.i2 (by simp)
    refine code_ext ?_ rfl
    simp only [Code.map, cd, Code.ofXs, triR, lx, if_true, Multiset.insert_eq_cons, Multiset.map_cons,
      Multiset.map_singleton, Crossing.map, hb, ea, eb, ec]
    simp only [A1, AT, AB, Aa, Ab, Ac, BT, BB, B2, Ba, Bb, Bc, CT, CB, C1, Cb, Cc]
  refine (nfL.trans ?_).trans nfR.symm
  rw [cL, cR]
  -- one Reidemeister III move
  have fr : ∀ {M : Fin (m + 1) → E}, (∀ p, ¬ R.Occurs (M p)) → (∀ p q, M p ≠ T q) →
      (∀ p q, M p ≠ B q) → ∀ p, ¬ (R + cd 0 (js ↑O T B)).Occurs (M p) :=
    fun hR hT hB p => fresh_rj (hR p) (fun q e => hT p q e.symm) (fun q e => hB p q e.symm)
  have fr1 := fr g.f1 g.t1 g.b1
  have fr2 := fr g.f2 g.t2 g.b2
  have tT : ∀ p, T p ≠ M₁ b ∧ T p ≠ M₁ a ∧ T p ≠ M₂ b := fun p =>
    ⟨fun e => g.t1 _ _ e.symm, fun e => g.t1 _ _ e.symm, fun e => g.t2 _ _ e.symm⟩
  have tB : ∀ p, B p ≠ M₁ b ∧ B p ≠ M₁ a ∧ B p ≠ M₂ b := fun p =>
    ⟨fun e => g.b1 _ _ e.symm, fun e => g.b1 _ _ e.symm, fun e => g.b2 _ _ e.symm⟩
  have r3 := Move.r3 (R + cd 0 (js ↑O T B)) (T a) (M₁ b) (B c) (T b) (M₁ a) (B b) (T c) (M₂ b) (B a)
    (by simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq]; exact ⟨fr1 b, fr1 a, fr2 b⟩)
    (fun e => hab (g.i1 _ _ e).symm) (g.d12 b b) (g.d12 a b)
    (by simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq]; exact ⟨tT a, tB c, tT b, tB b, tT c, tB a⟩)
  refine (ReidemeisterEquiv.of_move r3).trans ?_
  -- rename the inner edges
  have hx : Function.Injective ![M₁ b, M₁ a, M₂ b] := by
    intro k l e
    fin_cases k <;> fin_cases l <;> simp at e ⊢ <;>
      first | exact hab (g.i1 _ _ e).symm | exact hab (g.i1 _ _ e) | exact g.d12 _ _ e |
        exact g.d12 _ _ e.symm
  have hy : Function.Injective ![N₂ b, N₁ c, N₁ b] := by
    intro k l e
    fin_cases k <;> fin_cases l <;> simp at e ⊢ <;>
      first | exact hbc (g'.i1 _ _ e) | exact hbc (g'.i1 _ _ e).symm | exact g'.d12 _ _ e |
        exact g'.d12 _ _ e.symm
  have fr1' := fr g'.f1 g'.t1 g'.b1
  have fr2' := fr g'.f2 g'.t2 g'.b2
  have frx : ∀ k, ¬ (R + cd 0 (js ↑O T B)).Occurs (![M₁ b, M₁ a, M₂ b] k) := by
    intro k; fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons] <;> first | exact fr1 _ | exact fr2 _
  have fry : ∀ k, ¬ (R + cd 0 (js ↑O T B)).Occurs (![N₂ b, N₁ c, N₁ b] k) := by
    intro k; fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons] <;> first | exact fr1' _ | exact fr2' _
  refine rename ![M₁ b, M₁ a, M₂ b] ![N₂ b, N₁ c, N₁ b] _ _ ?_
  rw [map_add _ (R + cd 0 (js ↑O T B)), map_add _ (R + cd 0 (js ↑O T B))]
  refine congrArg₂ (fun A B : Code (E ⊕ ULift.{u} (Fin 3)) => A + B) ?_ ?_
  · refine (Code.map_congr_occurs _ Sum.inl _ fun e he =>
        sb_off (x := ![M₁ b, M₁ a, M₂ b]) fun k hk => frx k (by rw [hk]; exact he)).trans
      (Code.map_congr_occurs Sum.inl _ _ fun e he =>
        (sb_off (x := ![N₂ b, N₁ c, N₁ b]) fun k hk => fry k (by rw [hk]; exact he)).symm)
  · have s0 : sb ![M₁ b, M₁ a, M₂ b] (M₁ b) = .inr ⟨0⟩ := sb_on hx 0
    have s1 : sb ![M₁ b, M₁ a, M₂ b] (M₁ a) = .inr ⟨1⟩ := sb_on hx 1
    have s2 : sb ![M₁ b, M₁ a, M₂ b] (M₂ b) = .inr ⟨2⟩ := sb_on hx 2
    have t0 : sb ![N₂ b, N₁ c, N₁ b] (N₂ b) = .inr ⟨0⟩ := sb_on hy 0
    have t1 : sb ![N₂ b, N₁ c, N₁ b] (N₁ c) = .inr ⟨1⟩ := sb_on hy 1
    have t2 : sb ![N₂ b, N₁ c, N₁ b] (N₁ b) = .inr ⟨2⟩ := sb_on hy 2
    have xT : ∀ p, sb ![M₁ b, M₁ a, M₂ b] (T p) = .inl (T p) := fun p => sb_off fun k hk => by
      fin_cases k <;> simp at hk <;> first | exact g.t1 _ _ hk | exact g.t2 _ _ hk
    have xB : ∀ p, sb ![M₁ b, M₁ a, M₂ b] (B p) = .inl (B p) := fun p => sb_off fun k hk => by
      fin_cases k <;> simp at hk <;> first | exact g.b1 _ _ hk | exact g.b2 _ _ hk
    have yT : ∀ p, sb ![N₂ b, N₁ c, N₁ b] (T p) = .inl (T p) := fun p => sb_off fun k hk => by
      fin_cases k <;> simp at hk <;> first | exact g'.t1 _ _ hk | exact g'.t2 _ _ hk
    have yB : ∀ p, sb ![N₂ b, N₁ c, N₁ b] (B p) = .inl (B p) := fun p => sb_off fun k hk => by
      fin_cases k <;> simp at hk <;> first | exact g'.b1 _ _ hk | exact g'.b2 _ _ hk
    simp only [Code.ofXs, Code.map, triR, Multiset.insert_eq_cons, Multiset.map_cons,
      Multiset.map_singleton, Multiset.map_zero, Crossing.map, s0, s1, s2, t0, t1, t2, xT, xB, yT, yB]

/-! ### Closures of words -/

omit [DecidableEq E] in
theorem occurs_ic {t : ℤ} {top bot : Fin (m + 1) → E} {e : E} (h : (ic t top bot).Occurs e) :
    ∃ p, e = top p ∨ e = bot p := by
  rcases h with ⟨_, h, _⟩ | ⟨j, hj, hm⟩
  · simp [ic, cd] at h
  · simp only [ic, cd, Multiset.mem_map] at hj
    obtain ⟨p, _, rfl⟩ := hj
    exact ⟨p, by tauto⟩

/-- The canonical rows of a word with `n` levels. -/
def can (n : ℕ) (k : ℕ) (p : Fin (m + 1)) : Fin (n + 1) × Fin (m + 1) := (⟨min k n, by omega⟩, p)

/-- The closure of a word with its canonical rows. -/
def cc (w : List (Option (Fin m × Bool))) : Code (Fin (w.length + 1) × Fin (m + 1)) :=
  clo w (can w.length)

/-- Two words have **equivalent closures**. -/
def CloEq (w w' : List (Option (Fin m × Bool))) : Prop :=
  ReidemeisterEquiv.{0} ⟨_, cc w⟩ ⟨_, cc w'⟩

theorem cloEq_equivalence : Equivalence (CloEq (m := m)) :=
  ⟨fun _ => ReidemeisterEquiv.refl _, fun h => h.symm, fun h h' => h.trans h'⟩

/-- **A closure does not depend on the names of its rows.** -/
theorem cc_embed {F : Type} [Fintype F] [DecidableEq F] (w : List (Option (Fin m × Bool)))
    (ρ : ℕ → Fin (m + 1) → F)
    (hinj : ∀ k k' p p', k ≤ w.length → k' ≤ w.length → ρ k p = ρ k' p' → k = k' ∧ p = p') :
    ReidemeisterEquiv ⟨_, cc w⟩ ⟨F, clo w ρ⟩ := by
  let f : Fin (w.length + 1) × Fin (m + 1) → F := fun kp => ρ kp.1 kp.2
  have hf : Function.Injective f := by
    rintro ⟨k, p⟩ ⟨k', p'⟩ e
    obtain ⟨e1, e2⟩ := hinj k k' p p' (by omega) (by omega) e
    exact Prod.ext (Fin.ext e1) e2
  refine (ReidemeisterEquiv.of_move (Move.embed ⟨f, hf⟩ (cc w))).trans (.of_eq (.refl _) rfl ?_)
  have hc : ∀ k ≤ w.length, f ∘ can w.length k = ρ k := fun k hk => funext fun p => by
    simp only [Function.comp_apply, f, can, Nat.min_eq_left hk]
  simp only [cc, clo, map_add, wc_map, ic_map]
  show wc w (fun k => f ∘ can w.length k) + ic 1 (f ∘ can w.length w.length) (f ∘ can w.length 0) = _
  rw [wc_congr w (σ := ρ) fun k hk => hc k hk, hc _ le_rfl, hc 0 (Nat.zero_le _)]

/-- The rows of `u ++ w' ++ v`: those outside `w'` are the rows of `u ++ w ++ v`, those inside are new. -/
def spl (L a n n' : ℕ) (k : ℕ) (p : Fin (m + 1)) :
    (Fin (L + 1) × Fin (m + 1)) ⊕ (Fin (n' + 1) × Fin (m + 1)) :=
  if k < a + n' then (if k ≤ a then .inl (can L k p) else .inr (can n' (k - a) p))
  else .inl (can L (k - n' + n) p)

/-- **Local moves act inside closures.** -/
theorem loc_clo (u w w' v : List (Option (Fin m × Bool))) (hw : 0 < w.length) (hw' : 0 < w'.length)
    (h : Loc.{0} w w') :
    CloEq (u ++ w ++ v) (u ++ w' ++ v) := by
  set a := u.length with ha
  set n := w.length with hn
  set n' := w'.length with hn'
  set b := v.length with hb
  set L := a + n + b with hLd
  have hL : (u ++ w ++ v).length = L := by simp only [List.length_append]; omega
  have hL' : (u ++ w' ++ v).length = a + n' + b := by simp only [List.length_append]; omega
  let ρ : ℕ → Fin (m + 1) → (Fin (L + 1) × Fin (m + 1)) ⊕ (Fin (n' + 1) × Fin (m + 1)) :=
    fun k p => .inl (can L k p)
  let ρ' := spl (m := m) L a n n'
  have i1 := cc_embed (u ++ w ++ v) ρ (by
    intro k k' p p' hk hk' e
    rw [hL] at hk hk'
    simp only [ρ, can, Sum.inl.injEq, Prod.mk.injEq, Fin.mk.injEq] at e
    exact ⟨by omega, e.2⟩)
  have i2 := cc_embed (u ++ w' ++ v) ρ' (by
    intro k k' p p' hk hk' e
    rw [hL'] at hk hk'
    simp only [ρ', spl, can] at e
    split_ifs at e <;> simp only [Sum.inl.injEq, Sum.inr.injEq, reduceCtorEq, Prod.mk.injEq,
      Fin.mk.injEq] at e <;> exact ⟨by omega, e.2⟩)
  refine i1.trans (ReidemeisterEquiv.trans ?_ i2.symm)
  set R := wc u ρ + wc v (sh ρ (a + n)) + ic 1 (ρ L) (ρ 0)
  have eu : wc u ρ' = wc u ρ := wc_congr u fun k hk => funext fun p => by
    simp only [ρ', ρ, spl, if_pos (show k < a + n' by omega), if_pos (show k ≤ a from hk)]
  have ev : wc v (sh ρ' (a + n')) = wc v (sh ρ (a + n)) := wc_congr v fun k hk => funext fun p => by
    simp only [sh, ρ', ρ, spl, if_neg (show ¬ a + n' + k < a + n' by omega),
      show a + n' + k - n' + n = a + n + k by omega]
  have eL : ρ' (a + n' + b) = ρ L := funext fun p => by
    simp only [ρ', ρ, spl, if_neg (show ¬ a + n' + b < a + n' by omega),
      show a + n' + b - n' + n = L by omega]
  have e0 : ρ' 0 = ρ 0 := funext fun p => by
    simp only [ρ', ρ, spl, if_pos (show 0 < a + n' by omega), if_pos (Nat.zero_le a)]
  have d1 : clo (u ++ w ++ v) ρ = R + wc w (sh ρ a) := by
    rw [clo, wc_append, wc_append, hL]
    simp only [List.length_append]
    exact code_ext (by simp [R]; abel) (by simp [R]; abel)
  have d2 : clo (u ++ w' ++ v) ρ' = R + wc w' (sh ρ' a) := by
    rw [clo, wc_append, wc_append, hL']
    simp only [List.length_append]
    rw [eu, ev, eL, e0]
    exact code_ext (by simp [R]; abel) (by simp [R]; abel)
  rw [d1, d2]
  have hRρ : ∀ e, R.Occurs e → ∃ k p, (k ≤ a ∨ a + n ≤ k) ∧ k ≤ L ∧ e = ρ k p := by
    intro e he
    rw [occurs_add, occurs_add] at he
    rcases he with (he | he) | he
    · obtain ⟨k, p, hk, rfl⟩ := occurs_wc he
      exact ⟨k, p, .inl hk, by omega, rfl⟩
    · obtain ⟨k, p, hk, rfl⟩ := occurs_wc he
      exact ⟨a + n + k, p, .inr (by omega), by omega, rfl⟩
    · obtain ⟨p, rfl | rfl⟩ := occurs_ic he
      exacts [⟨L, p, .inr (by omega), le_rfl, rfl⟩, ⟨0, p, .inl (Nat.zero_le _), Nat.zero_le _, rfl⟩]
  refine h _ R (sh ρ a) (sh ρ' a) ⟨?_, ?_⟩ ⟨?_, ?_⟩ ?_ ?_
  · intro k k' p p' hk hk' e
    simp only [sh, ρ, can, Sum.inl.injEq, Prod.mk.injEq, Fin.mk.injEq] at e
    exact ⟨by omega, e.2⟩
  · intro k p hk hkn he
    obtain ⟨k', p', hk', hkL, e⟩ := hRρ _ he
    simp only [sh, ρ, can, Sum.inl.injEq, Prod.mk.injEq, Fin.mk.injEq] at e
    omega
  · intro k k' p p' hk hk' e
    simp only [sh, ρ', spl, can] at e
    split_ifs at e <;> simp only [Sum.inl.injEq, Sum.inr.injEq, reduceCtorEq, Prod.mk.injEq,
      Fin.mk.injEq] at e <;> exact ⟨by omega, e.2⟩
  · intro k p hk hkn he
    obtain ⟨k', p', _, _, e⟩ := hRρ _ he
    simp only [sh, ρ', ρ, spl, if_pos (show a + k < a + n' by omega),
      if_neg (show ¬ a + k ≤ a by omega), reduceCtorEq] at e
  · funext p
    simp only [sh, ρ', ρ, spl, if_pos (show a + 0 < a + n' by omega), if_pos (show a + 0 ≤ a by omega)]
  · funext p
    show spl L a n n' (a + n') p = Sum.inl (can L (a + n) p)
    rw [spl, if_neg (lt_irrefl _), Nat.add_sub_cancel]

/-! ### Words up to local moves -/

/-- **Joins along a row compose.** -/
theorem mrgRow [Fintype E] (R : Code E) (S : List (Fin (m + 1))) (hS : S.Nodup) (A M C : Fin (m + 1) → E)
    (t t' : ℤ) (hinj : ∀ p ∈ S, ∀ q ∈ S, M p = M q → p = q) (hR : ∀ p ∈ S, ¬ R.Occurs (M p))
    (hA : ∀ p ∈ S, ∀ q ∈ S, M p ≠ A q) (hC : ∀ p ∈ S, ∀ q ∈ S, M p ≠ C q) :
    ReidemeisterEquiv
      ⟨E, R + cd 0 ↑(S.map fun p => (A p, M p, t)) + cd 0 ↑(S.map fun p => (M p, C p, t'))⟩
      ⟨E, R + cd 0 ↑(S.map fun p => (A p, C p, t + t'))⟩ := by
  induction S generalizing R with
  | nil => exact .of_eq (.refl _) (code_ext (by simp [cd]) (by simp [cd])) rfl
  | cons p S ih =>
    simp only [List.nodup_cons] at hS
    simp only [List.mem_cons, forall_eq_or_imp] at hinj hR hA hC
    have hq : ∀ q ∈ S, M p ≠ M q := fun q hq e => hS.1 (hinj.1.2 q hq e ▸ hq)
    set R' := R + cd 0 ↑(S.map fun p => (A p, M p, t)) + cd 0 ↑(S.map fun p => (M p, C p, t'))
    have hp : ¬ R'.Occurs (M p) := by
      intro h
      rw [occurs_add, occurs_add] at h
      rcases h with (h | ⟨_, h, _⟩ | ⟨j, hj, hm⟩) | ⟨_, h, _⟩ | ⟨j, hj, hm⟩
      · exact hR.1 h
      · simp [cd] at h
      · simp only [cd, Multiset.mem_coe, List.mem_map] at hj
        obtain ⟨q, hqS, rfl⟩ := hj
        rcases hm with hm | hm
        · exact hA.1.2 q hqS hm.symm
        · exact hq q hqS hm.symm
      · simp [cd] at h
      · simp only [cd, Multiset.mem_coe, List.mem_map] at hj
        obtain ⟨q, hqS, rfl⟩ := hj
        rcases hm with hm | hm
        · exact hq q hqS hm.symm
        · exact hC.1.2 q hqS hm.symm
    have st := mrg R' (A p) (M p) (C p) t t' _ rfl hp hA.1.1 hC.1.1
    refine (st.of_eq (code_ext (by simp [R', cd]) (by
      simp [R', cd, ← Multiset.cons_coe, ← Multiset.singleton_add, Multiset.insert_eq_cons]; abel)) rfl).trans ?_
    have ih' := ih (R + cd 0 {(A p, C p, t + t')}) hS.2 (fun a ha b hb => hinj.2 a ha |>.2 b hb)
      (fun q hq h => by
        rw [occurs_add] at h
        rcases h with h | ⟨_, h, _⟩ | ⟨j, hj, hm⟩
        · exact hR.2 q hq h
        · simp [cd] at h
        · simp only [cd, Multiset.mem_singleton] at hj; subst hj
          rcases hm with hm | hm
          · exact (hA.2 q hq).1 hm.symm
          · exact (hC.2 q hq).1 hm.symm)
      (fun a ha b hb => (hA.2 a ha).2 b hb) (fun a ha b hb => (hC.2 a ha).2 b hb)
    exact ih'.of_eq (code_ext (by simp [R', cd]) (by simp [R', cd]; abel))
      (code_ext (by simp [cd]) (by simp [cd, ← Multiset.cons_coe, ← Multiset.singleton_add]; abel))

/-- **An empty closure level goes**: the closure of the word with one empty level is the closure of
the empty word. -/
theorem cloEq_none_nil : CloEq (m := m) [none] [] := by
  have st := mrgRow (cd 0 0 : Code (Fin 2 × Fin (m + 1))) (List.finRange (m + 1)) (List.nodup_finRange _)
    (can 1 0) (can 1 1) (can 1 0) 0 1 (fun p _ q _ e => (Prod.mk.inj e).2)
    (fun p _ h => by rcases h with ⟨_, h, _⟩ | ⟨_, h, _⟩ <;> simp [cd] at h)
    (fun p _ q _ e => by simp [can, Prod.ext_iff] at e) (fun p _ q _ e => by simp [can, Prod.ext_iff] at e)
  let f : Fin 1 × Fin (m + 1) → Fin 2 × Fin (m + 1) := fun kp => (Fin.castSucc kp.1, kp.2)
  have hf : Function.Injective f := fun x y e => Prod.ext (Fin.castSucc_injective _ (Prod.mk.inj e).1)
    (Prod.mk.inj e).2
  have em := ReidemeisterEquiv.of_move (Move.embed ⟨f, hf⟩ (cc (m := m) []))
  refine (st.of_eq ?_ ?_).trans em.symm
  · show wc [none] (can 1) + ic 1 (can 1 1) (can 1 0) = _
    have : wc [none] (can (m := m) 1) = ic 0 (can 1 0) (can 1 1) + cd 0 0 := rfl
    rw [this, ic_eq, ic_eq]
    exact code_ext (by simp [cd]) (by simp [cd])
  · show _ = (wc [] (can 0) + ic 1 (can 0 0) (can 0 0)).map f
    rw [map_add, ic_map, ic_eq]
    have hc : f ∘ can (m := m) 0 0 = can 1 0 := funext fun p => by simp [f, can]
    rw [hc]
    exact code_ext (by simp [cd, wc, Code.map]) (by simp [cd, wc, Code.map])

/-- The local moves between words. -/
inductive LocRel : List (Option (Fin m × Bool)) → List (Option (Fin m × Bool)) → Prop
  | noneNil : LocRel [none] []
  | cancel (i : Fin m) (s : Bool) : LocRel [some (i, s), some (i, !s)] [none]
  | far (i j : Fin m) (b c : Bool) (h : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
      LocRel [some (i, b), some (j, c)] [some (j, c), some (i, b)]
  | braid (i j : Fin m) (h : j.val = i.val + 1) :
      LocRel [some (i, true), some (j, true), some (i, true)] [some (j, true), some (i, true), some (j, true)]

/-- A local move in any context gives equivalent closures. -/
theorem cloEq_ctx {x y : List (Option (Fin m × Bool))} (h : LocRel x y) (u v : List (Option (Fin m × Bool))) :
    CloEq (u ++ x ++ v) (u ++ y ++ v) := by
  cases h with
  | cancel i s => exact loc_clo u _ _ v (by simp) (by simp) (loc_cancel i s)
  | far i j b c h => exact loc_clo u _ _ v (by simp) (by simp) (loc_far i j b c h)
  | braid i j h => exact loc_clo u _ _ v (by simp) (by simp) (loc_braid i j h)
  | noneNil =>
    rcases v with _ | ⟨z, v⟩
    · rcases u.eq_nil_or_concat with rfl | ⟨u, z, rfl⟩
      · exact cloEq_none_nil
      · have := loc_clo u [z, none] [z] [] (by simp) (by simp) (loc_none_right z)
        simpa using this
    · have := loc_clo u [none, z] [z] v (by simp) (by simp) (loc_none_left z)
      simpa using this

/-- The relation of local moves on the free monoid of letters. -/
def locR (x y : FreeMonoid (Option (Fin m × Bool))) : Prop := LocRel x.toList y.toList

/-- **Words that agree up to local moves have equivalent closures.** -/
theorem cloEq_of_conGen {x y : FreeMonoid (Option (Fin m × Bool))} (h : conGen locR x y) :
    ∀ u v, CloEq (u ++ x.toList ++ v) (u ++ y.toList ++ v) := by
  induction h with
  | of x y h => exact fun u v => cloEq_ctx h u v
  | refl x => exact fun u v => ReidemeisterEquiv.refl _
  | symm _ ih => exact fun u v => (ih u v).symm
  | trans _ _ ih ih' => exact fun u v => (ih u v).trans (ih' u v)
  | mul _ _ ih ih' =>
    intro u v
    rename_i a b c d _ _
    have h1 := ih u (c.toList ++ v)
    have h2 := ih' (u ++ b.toList) v
    simp only [FreeMonoid.toList_mul, List.append_assoc] at h1 h2 ⊢
    exact h1.trans h2

/-! ### Rotating a closure -/

/-- **A letter moves from the top of a closure to its bottom**, by a turn slide past its crossing. -/
theorem cloEq_rotate_some (i : Fin m) (s : Bool) (w : List (Option (Fin m × Bool))) :
    CloEq (some (i, s) :: w) (w ++ [some (i, s)]) := by
  set n := w.length with hn
  set a := i.castSucc
  set b := i.succ
  have hab : a ≠ b := fun e => by simp [a, b, Fin.ext_iff] at e
  let ρ : ℕ → Fin (m + 1) → Fin (n + 1 + 1) × Fin (m + 1) := can (n + 1)
  let ρ' : ℕ → Fin (m + 1) → Fin (n + 1 + 1) × Fin (m + 1) := fun k p =>
    if k < n + 1 then ρ (k + 1) p else ρ 0 (Equiv.swap a b p)
  have hlen : (w ++ [some (i, s)]).length = n + 1 := by simp [hn]
  have i2 := cc_embed (w ++ [some (i, s)]) ρ' (by
    intro k k' p p' hk hk' e
    rw [hlen] at hk hk'
    simp only [ρ', ρ, can] at e
    split_ifs at e <;> simp only [Prod.mk.injEq, Fin.mk.injEq] at e
    · exact ⟨by omega, e.2⟩
    · omega
    · omega
    · exact ⟨by omega, (Equiv.swap a b).injective e.2⟩)
  refine ReidemeisterEquiv.trans ?_ i2.symm
  show ReidemeisterEquiv ⟨_, clo (some (i, s) :: w) ρ⟩ ⟨_, clo (w ++ [some (i, s)]) ρ'⟩
  set T := ρ (n + 1)
  set Z := ρ 0
  set Y := ρ 1
  set Z' : Fin (m + 1) → Fin (n + 1 + 1) × Fin (m + 1) := fun p => Z (Equiv.swap a b p)
  set W := wc w (sh ρ 1)
  set O := othersL i
  have hO : O.Nodup := (List.nodup_finRange _).filter _
  have hZO : ∀ p ∈ O, Z' p = Z p := fun p hp => by
    obtain ⟨h1, h2⟩ := mem_othersL.1 hp
    exact congrArg Z (Equiv.swap_apply_of_ne_of_ne h1 h2)
  have hZa : Z' a = Z b := by simp [Z']
  have hZb : Z' b = Z a := by simp [Z']
  have hZZ : ∀ p q, Z p = Z q → p = q := fun p q e => (Prod.mk.inj e).2
  have hZT : ∀ p q, Z p ≠ T q := fun p q e => by simp [Z, T, ρ, can, Prod.ext_iff] at e
  have hZY : ∀ p q, Z p ≠ Y q := fun p q e => by simp [Z, Y, ρ, can, Prod.ext_iff] at e
  have hZW : ∀ p, ¬ W.Occurs (Z p) := fun p h => by
    obtain ⟨k, q, hk, e⟩ := occurs_wc h
    simp [Z, sh, ρ, can, Prod.ext_iff] at e
  -- both closures as a part with the letter and the joins of the other strands
  have L0 : clo (some (i, s) :: w) ρ = W + cd {lx i s Z Y} {(T a, Z a, 1), (T b, Z b, 1)} +
      cd 0 ↑(O.map fun p => (T p, Z p, (1 : ℤ))) + cd 0 ↑(O.map fun p => (Z p, Y p, (0 : ℤ))) := by
    show lc (some (i, s)) (ρ 0) (ρ 1) + wc w (sh ρ 1) + ic 1 (ρ (n + 1)) (ρ 0) = _
    refine code_ext ?_ ?_
    · simp [lc, ic, cd, W, ← Multiset.singleton_add]; abel
    · simp only [lc, ic, cd, add_js, univ_split i, others_eq, lj_eq, Multiset.map_coe, W, Z, Y, T, O]
      simp [Multiset.insert_eq_cons, ← Multiset.singleton_add]; abel
  have ew : wc w ρ' = W := wc_congr w fun k hk => funext fun p => by
    simp only [ρ', sh, if_pos (show k < n + 1 by omega), Nat.add_comm 1 k]
  have e1 : ρ' n = T := funext fun p => by simp only [ρ', if_pos (Nat.lt_succ_self n), T]
  have e2 : ρ' (n + 1) = Z' := funext fun p => by simp only [ρ', if_neg (lt_irrefl _), Z', Z]
  have e0 : ρ' 0 = Y := funext fun p => by simp only [ρ', if_pos (Nat.succ_pos n), Y, Nat.zero_add]
  have R0 : clo (w ++ [some (i, s)]) ρ' = W + cd {lx i s T Z'} {(Z' a, Y a, 1), (Z' b, Y b, 1)} +
      cd 0 ↑(O.map fun p => (T p, Z p, (0 : ℤ))) + cd 0 ↑(O.map fun p => (Z p, Y p, (1 : ℤ))) := by
    rw [clo, wc_append, hlen, ew]
    have : wc [some (i, s)] (sh ρ' n) = lc (some (i, s)) (ρ' n) (ρ' (n + 1)) + cd 0 0 := by
      simp only [wc, sh, Nat.add_zero]
    rw [this, e1, e2, e0]
    have m1 : O.map (fun p => (T p, Z' p, (0 : ℤ))) = O.map fun p => (T p, Z p, 0) :=
      List.map_congr_left fun p hp => by rw [hZO p hp]
    have m2 : O.map (fun p => (Z' p, Y p, (1 : ℤ))) = O.map fun p => (Z p, Y p, 1) :=
      List.map_congr_left fun p hp => by rw [hZO p hp]
    refine code_ext ?_ ?_
    · simp [lc, ic, cd, ← Multiset.singleton_add]
    · simp only [lc, ic, cd, add_js, univ_split i, others_eq, lj_eq, Multiset.map_coe]
      rw [m1, m2]
      simp [Multiset.insert_eq_cons, ← Multiset.singleton_add, O]; abel
  rw [L0, R0]
  have hpa : ∀ p ∈ O, Z p ≠ Z a := fun p hp e => (mem_othersL.1 hp).1 (hZZ _ _ e)
  have hpb : ∀ p ∈ O, Z p ≠ Z b := fun p hp e => (mem_othersL.1 hp).2 (hZZ _ _ e)
  have frX : ∀ (X : Crossing (Fin (n + 1 + 1) × Fin (m + 1))) (J : Multiset _),
      (∀ p ∈ O, ¬ X.Mentions (Z p)) → (∀ p ∈ O, ∀ j ∈ J, j.1 ≠ Z p ∧ j.2.1 ≠ Z p) →
      ∀ p ∈ O, ¬ (W + cd {X} J).Occurs (Z p) := by
    intro X J hX hJ p hp h
    rw [occurs_add] at h
    rcases h with h | ⟨x, hx, hm⟩ | ⟨j, hj, hm⟩
    · exact hZW p h
    · simp only [cd, Multiset.mem_singleton] at hx; subst hx; exact hX p hp hm
    · rcases hm with hm | hm
      · exact (hJ p hp j hj).1 hm
      · exact (hJ p hp j hj).2 hm
  have mt : ∀ p ∈ O, ∀ (U V : Fin (m + 1) → _), (∀ q, U q ≠ Z p ∨ q ≠ a ∧ q ≠ b) → (∀ q, V q ≠ Z p ∨ q ≠ a ∧ q ≠ b) →
      ¬ (lx i s U V).Mentions (Z p) := by
    intro p hp U V hU hV hm
    have ha := (hU a).resolve_right fun h => h.1 rfl
    have hb' := (hU b).resolve_right fun h => h.2 rfl
    have hc := (hV a).resolve_right fun h => h.1 rfl
    have hd := (hV b).resolve_right fun h => h.2 rfl
    cases s <;> simp only [lx, Crossing.Mentions, ↓reduceIte, Bool.false_eq_true] at hm <;>
      rcases hm with hm | hm | hm | hm <;> first | exact ha hm | exact hb' hm | exact hc hm | exact hd hm
  have m1 := mrgRow (W + cd {lx i s Z Y} {(T a, Z a, 1), (T b, Z b, 1)}) O hO T Z Y 1 0
    (fun p _ q _ e => hZZ p q e)
    (frX _ _ (fun p hp => mt p hp Z Y (fun q => by
        by_cases hq : q = a ∨ q = b
        · rcases hq with rfl | rfl
          · exact .inl (hpa p hp).symm
          · exact .inl (hpb p hp).symm
        · push_neg at hq; exact .inr hq)
      (fun q => .inl fun e => hZY p q e.symm))
      (fun p hp j hj => by
        simp only [Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hj
        rcases hj with rfl | rfl
        · exact ⟨fun e => hZT p a e.symm, fun e => hpa p hp e.symm⟩
        · exact ⟨fun e => hZT p b e.symm, fun e => hpb p hp e.symm⟩))
    (fun p _ q _ => hZT p q) (fun p _ q _ => hZY p q)
  have m2 := mrgRow (W + cd {lx i s T Z'} {(Z' a, Y a, 1), (Z' b, Y b, 1)}) O hO T Z Y 0 1
    (fun p _ q _ e => hZZ p q e)
    (frX _ _ (fun p hp => mt p hp T Z' (fun q => .inl fun e => hZT p q e.symm) (fun q => by
        by_cases hq : q = a ∨ q = b
        · rcases hq with rfl | rfl
          · rw [hZa]; exact .inl (hpb p hp).symm
          · rw [hZb]; exact .inl (hpa p hp).symm
        · push_neg at hq; exact .inr hq))
      (fun p hp j hj => by
        simp only [Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hj
        rcases hj with rfl | rfl
        · exact ⟨by rw [hZa]; exact fun e => hpb p hp e.symm, fun e => hZY p a e.symm⟩
        · exact ⟨by rw [hZb]; exact fun e => hpa p hp e.symm, fun e => hZY p b e.symm⟩))
    (fun p _ q _ => hZT p q) (fun p _ q _ => hZY p q)
  refine m1.trans (ReidemeisterEquiv.trans ?_ m2.symm)
  set Q0 := W + cd 0 ↑(O.map fun p => (T p, Y p, (1 : ℤ)))
  have fr0 : ∀ q, ¬ Q0.Occurs (Z q) := fun q h => by
    rw [occurs_add] at h
    rcases h with h | ⟨_, h, _⟩ | ⟨j, hj, hm⟩
    · exact hZW q h
    · simp [cd] at h
    · simp only [cd, Multiset.mem_coe, List.mem_map] at hj
      obtain ⟨r, _, rfl⟩ := hj
      rcases hm with hm | hm
      · exact hZT q r hm.symm
      · exact hZY q r hm.symm
  have hZab : Z a ≠ Z b := fun e => hab (hZZ _ _ e)
  have ea : i.castSucc = a := rfl
  have eb : i.succ = b := rfl
  have hbd : ∀ x ∈ ({T b, Y a, T a, Y b} : Set _), x ≠ Z b ∧ x ≠ Z a ∧ x ≠ Z a ∧ x ≠ Z b := by
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq]
    exact ⟨⟨fun e => hZT _ _ e.symm, fun e => hZT _ _ e.symm, fun e => hZT _ _ e.symm, fun e => hZT _ _ e.symm⟩,
      ⟨fun e => hZY _ _ e.symm, fun e => hZY _ _ e.symm, fun e => hZY _ _ e.symm, fun e => hZY _ _ e.symm⟩,
      ⟨fun e => hZT _ _ e.symm, fun e => hZT _ _ e.symm, fun e => hZT _ _ e.symm, fun e => hZT _ _ e.symm⟩,
      ⟨fun e => hZY _ _ e.symm, fun e => hZY _ _ e.symm, fun e => hZY _ _ e.symm, fun e => hZY _ _ e.symm⟩⟩
  cases s
  · have sl := ReidemeisterEquiv.slide Q0 (T a) (Y b) (T b) (Y a) (Z a) (Z b) false 1 (fr0 _) (fr0 _) hZab
      (by
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq] at hbd ⊢
        exact ⟨⟨hbd.2.2.1.2.1, hbd.2.2.1.1⟩, ⟨hbd.2.2.2.2.1, hbd.2.2.2.1⟩, ⟨hbd.1.2.1, hbd.1.1⟩,
          ⟨hbd.2.1.2.1, hbd.2.1.1⟩⟩)
    refine sl.of_eq ?_ ?_
    · refine code_ext ?_ ?_ <;> simp [Q0, lx, cd, ofXs, ofJs, ea, eb, ← Multiset.singleton_add] <;> try abel
    · refine code_ext ?_ ?_ <;> simp [Q0, lx, cd, ofXs, ofJs, ea, eb, hZa, hZb, ← Multiset.singleton_add] <;> try abel
  · have sl := ReidemeisterEquiv.slide Q0 (T b) (Y a) (T a) (Y b) (Z b) (Z a) true 1 (fr0 _) (fr0 _) hZab.symm
      (by
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq] at hbd ⊢
        exact ⟨⟨hbd.1.1, hbd.1.2.1⟩, ⟨hbd.2.1.1, hbd.2.1.2.1⟩, ⟨hbd.2.2.1.1, hbd.2.2.1.2.1⟩,
          ⟨hbd.2.2.2.1, hbd.2.2.2.2.1⟩⟩)
    refine sl.of_eq ?_ ?_
    · refine code_ext ?_ ?_ <;> simp [Q0, lx, cd, ofXs, ofJs, ea, eb, ← Multiset.singleton_add] <;> try abel
    · refine code_ext ?_ ?_ <;> simp [Q0, lx, cd, ofXs, ofJs, ea, eb, hZa, hZb, ← Multiset.singleton_add] <;> try abel

/-! ### Stabilisation -/

/-- A letter on `m + 1` strands read on `m + 2` strands. -/
def stL : Option (Fin m × Bool) → Option (Fin (m + 1) × Bool) := Option.map (Prod.map Fin.castSucc id)

omit [DecidableEq E] in
theorem univ_cs : (Finset.univ.val : Multiset (Fin (m + 2))) =
    (Finset.univ.val : Multiset (Fin (m + 1))).map Fin.castSucc + {Fin.last (m + 1)} := by
  refine Multiset.Nodup.ext (Finset.nodup _) ?_ |>.2 fun p => ?_
  · refine Multiset.nodup_add.2 ⟨(Finset.nodup _).map (Fin.castSucc_injective _),
      Multiset.nodup_singleton _, Multiset.disjoint_left.2 fun {x} hx hx' => ?_⟩
    obtain ⟨y, _, rfl⟩ := Multiset.mem_map.1 hx
    exact Fin.castSucc_ne_last y (Multiset.mem_singleton.1 hx')
  · simp only [Finset.mem_val, Finset.mem_univ, Multiset.mem_add, Multiset.mem_map, true_and,
      Multiset.mem_singleton, true_iff]
    rcases Fin.eq_castSucc_or_eq_last p with ⟨q, rfl⟩ | rfl
    · exact .inl ⟨q, rfl⟩
    · exact .inr rfl

omit [DecidableEq E] in
theorem others_cs (i : Fin m) :
    others (i.castSucc : Fin (m + 1)) = (others i).map Fin.castSucc + {Fin.last (m + 1)} := by
  refine Multiset.Nodup.ext (Finset.nodup _) ?_ |>.2 fun p => ?_
  · refine Multiset.nodup_add.2 ⟨(Finset.nodup _).map (Fin.castSucc_injective _),
      Multiset.nodup_singleton _, Multiset.disjoint_left.2 fun {x} hx hx' => ?_⟩
    obtain ⟨y, _, rfl⟩ := Multiset.mem_map.1 hx
    exact Fin.castSucc_ne_last y (Multiset.mem_singleton.1 hx')
  · show p ∈ others (i.castSucc : Fin (m + 1)) ↔ _
    rw [mem_others, Multiset.mem_add, Multiset.mem_map, Multiset.mem_singleton]
    rcases Fin.eq_castSucc_or_eq_last p with ⟨q, rfl⟩ | rfl
    · have : (i.castSucc : Fin (m + 1)).succ = i.succ.castSucc := Fin.ext (by simp)
      rw [this]
      constructor
      · rintro ⟨h1, h2⟩
        exact .inl ⟨q, mem_others.2 ⟨fun e => h1 (by rw [e]), fun e => h2 (by rw [e])⟩, rfl⟩
      · rintro (⟨r, hr, e⟩ | e)
        · have := Fin.castSucc_injective _ e; subst this
          obtain ⟨h1, h2⟩ := mem_others.1 hr
          exact ⟨fun e' => h1 (Fin.castSucc_injective _ e'), fun e' => h2 (Fin.castSucc_injective _ e')⟩
        · exact absurd e (Fin.castSucc_ne_last q)
    · refine iff_of_true ⟨fun e => Fin.castSucc_ne_last _ e.symm, fun e => ?_⟩ (.inr rfl)
      have := congrArg Fin.val e
      simp at this
      omega

omit [DecidableEq E] in
theorem lc_stL (x : Option (Fin m × Bool)) (T B : Fin (m + 2) → E) :
    lc (stL x) T B = lc x (T ∘ Fin.castSucc) (B ∘ Fin.castSucc) +
      cd 0 {(T (Fin.last (m + 1)), B (Fin.last (m + 1)), 0)} := by
  rcases x with _ | ⟨i, b⟩
  · refine code_ext (by simp [stL, lc, ic, cd]) ?_
    simp only [stL, Option.map_none, lc, ic, cd, add_js, univ_cs, Multiset.map_add, Multiset.map_map,
      Multiset.map_singleton]
    try rfl
  · refine code_ext ?_ ?_
    · simp only [stL, Option.map_some, Prod.map, id, lc, cd, add_xs, add_zero]
      congr 1
    · simp only [stL, Option.map_some, Prod.map, id, lc, cd, add_js, lj, others_cs, Multiset.map_add,
        Multiset.map_map, Multiset.map_singleton]
      try rfl

/-- The joins down one column `c 0 → c 1 → ⋯ → c n`. -/
def col (c : ℕ → E) (n : ℕ) : List (E × E × ℤ) := (List.range n).map fun k => (c k, c (k + 1), 0)

omit [DecidableEq E] in
theorem col_succ (c : ℕ → E) (n : ℕ) : col c (n + 1) = (c 0, c 1, 0) :: col (fun k => c (1 + k)) n := by
  simp only [col, List.range_succ_eq_map, List.map_cons, List.map_map]
  congr 1
  refine List.map_congr_left fun k _ => ?_
  simp [Nat.add_comm]

omit [DecidableEq E] in
/-- **The levels of a stabilised word**: its code on `m + 2` strands is the code of the word on
`m + 1` strands, and the joins down the last strand. -/
theorem wc_stL (w : List (Option (Fin m × Bool))) (ρ : ℕ → Fin (m + 2) → E) :
    wc (w.map stL) ρ = wc w (fun k => ρ k ∘ Fin.castSucc) +
      cd 0 ↑(col (fun k => ρ k (Fin.last (m + 1))) w.length) := by
  induction w generalizing ρ with
  | nil => exact code_ext (by simp [wc, cd]) (by simp [wc, cd, col])
  | cons x w ih =>
    simp only [List.map_cons, wc, lc_stL, ih, List.length_cons, col_succ]
    have : sh (fun k => ρ k ∘ Fin.castSucc) 1 = fun k => ρ (1 + k) ∘ Fin.castSucc := rfl
    rw [this]
    refine code_ext (by simp [cd, sh] <;> abel) ?_
    simp only [add_js, cd, sh, ← Multiset.cons_coe, ← Multiset.singleton_add]
    abel

/-- Rename `c 1, …, c n` to `c 0`. -/
def cr (c : ℕ → E) (n : ℕ) (x : E) : E := if ∃ k < n, c (k + 1) = x then c 0 else x

/-- **A column of joins contracts**, renaming its edges to the first. -/
theorem colAbsorb [Fintype E] (c : ℕ → E) (n : ℕ) (hinj : ∀ k k', k ≤ n → k' ≤ n → c k = c k' → k = k')
    (D : Code E) (hD : ∀ k, 1 ≤ k → k < n → ¬ D.Occurs (c k)) (hn : 0 < n → D.Occurs (c n)) :
    ReidemeisterEquiv ⟨E, D + cd 0 ↑(col c n)⟩ ⟨E, D.map (cr c n)⟩ := by
  induction n generalizing D with
  | zero =>
    have : cr c 0 = id := funext fun x => by simp [cr]
    rw [this, Code.map_id]
    exact .of_eq (.refl _) (code_ext (by simp [cd]) (by simp [cd, col])) rfl
  | succ n ih =>
    have hc : ∀ k, k < n + 1 → c (k + 1) ≠ c 0 := fun k hk e => by
      have := hinj _ _ (by omega) (by omega) e; omega
    set D' := D + cd 0 {(c n, c (n + 1), 0)}
    have key := ih (fun k k' hk hk' e => hinj k k' (by omega) (by omega) e) D'
      (fun k hk hkn h => by
        rw [occurs_add] at h
        rcases h with h | ⟨_, h, _⟩ | ⟨j, hj, hm⟩
        · exact hD k hk (by omega) h
        · simp [cd] at h
        · simp only [cd, Multiset.mem_singleton] at hj; subst hj
          rcases hm with hm | hm
          · have := hinj _ _ (by omega) (by omega) hm; omega
          · have := hinj _ _ (by omega) (by omega) hm; omega)
      (fun _ => (occurs_add _ _ _).2 (.inr (.inr ⟨(c n, c (n + 1), 0), by simp [cd], .inl rfl⟩)))
    have e1 : D + cd 0 ↑(col c (n + 1)) = D' + cd 0 ↑(col c n) := by
      refine code_ext (by simp [D', cd]) ?_
      simp only [D', col, List.range_succ, List.map_append, List.map_cons, List.map_nil, add_js, cd,
        ← Multiset.coe_add, Multiset.coe_singleton]
      abel
    refine (key.of_eq e1 rfl).trans ?_
    have hcn : cr c n (c n) = c 0 := by
      rcases Nat.eq_zero_or_pos n with rfl | hpos
      · simp [cr]
      · rw [cr, if_pos ⟨n - 1, by omega, by rw [Nat.sub_add_cancel hpos]⟩]
    have hcn1 : cr c n (c (n + 1)) = c (n + 1) := by
      rw [cr, if_neg]
      rintro ⟨k, hk, e⟩
      have := hinj _ _ (by omega) (by omega) e; omega
    have e2 : D'.map (cr c n) = cd 0 0 + D.map (cr c n) + cd 0 {(c 0, c (n + 1), 0)} := by
      refine code_ext (by simp [D', Code.map, cd]) ?_
      simp [D', Code.map, cd, Prod.map, hcn, hcn1]
    rw [e2]
    have ab := absorb (cd 0 0) (D.map (cr c n)) (c 0) (c (n + 1)) (fun e => hc n (by omega) e)
      (fun h => by rcases h with ⟨_, h, _⟩ | ⟨_, h, _⟩ <;> simp [cd] at h)
      (by rw [← hcn1]; exact occurs_map_of _ (hn (by omega))) _ (.inl rfl)
    refine ab.of_eq rfl ?_
    have h0 : ∀ X : Code E, cd 0 0 + X = X := fun X => code_ext (by simp [cd]) (by simp [cd])
    rw [h0, Code.map_map]
    refine Code.map_congr_occurs _ _ _ fun x _ => ?_
    simp only [Function.comp_apply, cr]
    by_cases h1 : ∃ k < n, c (k + 1) = x
    · rw [if_pos h1, if_pos (let ⟨k, hk, e⟩ := h1; ⟨k, by omega, e⟩)]
      exact Function.update_of_ne (fun e => hc n (by omega) e.symm) _ _
    · rw [if_neg h1]
      by_cases h2 : x = c (n + 1)
      · subst h2; rw [Function.update_self, if_pos ⟨n, by omega, rfl⟩]
      · rw [Function.update_of_ne h2, if_neg]
        · rfl
        · rintro ⟨k, hk, e⟩
          rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
          · exact h1 ⟨k, hk, e⟩
          · exact h2 e.symm

omit [DecidableEq E] in
theorem others_last_split (f : Fin (m + 2) → E × E × ℤ) :
    (others (Fin.last m : Fin (m + 1))).map f + {f (Fin.last m).castSucc} =
      (Finset.univ.val : Multiset (Fin (m + 1))).map (f ∘ Fin.castSucc) := by
  have h1 := univ_split (Fin.last m) f
  rw [univ_cs, Multiset.map_add, Multiset.map_map, Multiset.map_singleton, Fin.succ_last,
    Multiset.insert_eq_cons, ← Multiset.singleton_add, ← add_assoc] at h1
  exact (add_right_cancel h1).symm

/-- **Stabilisation is Reidemeister I**: the closure of `w σₘ^{±1}` on `m + 2` strands is the
closure of `w` on `m + 1` strands. -/
theorem stab_clo (w : List (Option (Fin m × Bool))) (s : Bool) :
    ReidemeisterEquiv.{0} ⟨_, cc (w.map stL ++ [some (Fin.last m, s)])⟩ ⟨_, cc w⟩ := by
  set N := w.length with hN
  set W := w.map stL ++ [some (Fin.last m, s)]
  have hW : W.length = N + 1 := by simp [W, hN]
  let ρ : ℕ → Fin (m + 2) → Fin (N + 1 + 1) × Fin (m + 2) := can (N + 1)
  let ρ' : ℕ → Fin (m + 1) → Fin (N + 1 + 1) × Fin (m + 2) := fun k => ρ k ∘ Fin.castSucc
  have hρ : ∀ j j' p p', j ≤ N + 1 → j' ≤ N + 1 → ρ j p = ρ j' p' → j = j' ∧ p = p' := by
    intro j j' p p' hj hj' e
    simp only [ρ, can, Prod.mk.injEq, Fin.mk.injEq] at e
    exact ⟨by omega, e.2⟩
  have c0 := cc_embed W ρ (fun j j' p p' hj hj' e => hρ j j' p p' (hW ▸ hj) (hW ▸ hj') e)
  have c4 := cc_embed w ρ' (fun j j' p p' hj hj' e => by
    obtain ⟨h1, h2⟩ := hρ j j' _ _ (by omega) (by omega) e
    exact ⟨h1, Fin.castSucc_injective _ h2⟩)
  refine c0.trans (ReidemeisterEquiv.trans ?_ c4.symm)
  set q := Fin.last (m + 1)
  set m' : Fin (m + 2) := (Fin.last m).castSucc
  have hq : (Fin.last m).succ = q := Fin.succ_last m
  have hm'q : m' ≠ q := Fin.castSucc_ne_last _
  set cq : ℕ → Fin (N + 1 + 1) × Fin (m + 2) := fun k => ρ k q
  set D := wc w ρ' + lc (some (Fin.last m, s)) (ρ N) (ρ (N + 1)) + ic 1 (ρ (N + 1)) (ρ 0)
  have e1 : clo W ρ = D + cd 0 ↑(col cq N) := by
    rw [clo, wc_append, hW, wc_stL, List.length_map]
    have : wc [some (Fin.last m, s)] (sh ρ N) =
        lc (some (Fin.last m, s)) (ρ N) (ρ (N + 1)) + cd 0 0 := by
      simp only [wc, sh, Nat.add_zero]
    rw [this]
    exact code_ext (by simp [D, cd]; abel) (by simp [D, cd]; abel)
  have crFix : ∀ j p, ¬ (1 ≤ j ∧ j ≤ N ∧ p = q) → j ≤ N + 1 → cr cq N (ρ j p) = ρ j p := by
    intro j p hjp hj
    rw [cr, if_neg]
    rintro ⟨k, hk, e⟩
    obtain ⟨h1, h2⟩ := hρ _ _ _ _ (by omega) hj e
    exact hjp ⟨by omega, by omega, h2.symm⟩
  have crN : cr cq N (ρ N q) = ρ 0 q := by
    rcases Nat.eq_zero_or_pos N with h0 | hpos
    · rw [cr, if_neg (by rintro ⟨k, hk, _⟩; omega)]
      exact Prod.ext (Fin.ext (by simp [ρ, can]; omega)) rfl
    · rw [cr, if_pos ⟨N - 1, by omega, by simp only [cq]; rw [Nat.sub_add_cancel hpos]⟩]
  have c1 := colAbsorb cq N (fun k k' hk hk' e => (hρ k k' q q (by omega) (by omega) e).1) D
    (fun k hk hkN h => by
      rw [occurs_add, occurs_add] at h
      rcases h with (h | h) | h
      · obtain ⟨j, p, hj, e⟩ := occurs_wc h
        exact Fin.castSucc_ne_last p ((hρ _ _ _ _ (by omega) (by omega) e).2.symm)
      · obtain ⟨p, e | e⟩ := occurs_lc h
        · have := (hρ _ _ _ _ (by omega) (by omega) e).1; omega
        · have := (hρ _ _ _ _ (by omega) (by omega) e).1; omega
      · obtain ⟨p, e | e⟩ := occurs_ic h
        · have := (hρ _ _ _ _ (by omega) (by omega) e).1; omega
        · have := (hρ _ _ _ _ (by omega) (by omega) e).1; omega)
    (fun _ => (occurs_add _ _ _).2 (.inl ((occurs_add _ _ _).2 (.inr (.inl ⟨lx (Fin.last m) s (ρ N) (ρ (N + 1)),
      by simp [lc, cd], by cases s <;> simp [lx, Crossing.Mentions, hq, cq]⟩)))))
  refine (c1.of_eq e1 rfl).trans ?_
  -- the kink
  set J := js (others (Fin.last m : Fin (m + 1))) (ρ N) (ρ (N + 1))
  set Cl := (Finset.univ.val : Multiset (Fin (m + 1))).map fun p => (ρ (N + 1) p.castSucc, ρ 0 p.castSucc, (1 : ℤ))
  set R := wc w ρ' + cd 0 J + cd 0 Cl
  have e2 : D.map (cr cq N) = R + (ofXs {kink (ρ N m') (ρ (N + 1) m') (ρ (N + 1) q) (ρ 0 q) (!s) s} +
      ofJs {(ρ (N + 1) q, ρ 0 q, kinkTurn (!s) s)}) := by
    have hw : (wc w ρ').map (cr cq N) = wc w ρ' := Code.map_eq_self_of_occurs _ _ fun x hx => by
      obtain ⟨j, p, hj, rfl⟩ := occurs_wc hx
      exact crFix j _ (fun h => Fin.castSucc_ne_last p h.2.2) (by omega)
    have hi : (ic 1 (ρ (N + 1)) (ρ 0)).map (cr cq N) = ic 1 (ρ (N + 1)) (ρ 0) :=
      Code.map_eq_self_of_occurs _ _ fun x hx => by
        obtain ⟨p, rfl | rfl⟩ := occurs_ic hx
        · exact crFix _ p (by omega) le_rfl
        · exact crFix 0 p (by omega) (by omega)
    have hJ : J.map (Prod.map (cr cq N) (Prod.map (cr cq N) id)) = J := by
      refine (Multiset.map_congr rfl fun j hj => ?_).trans (Multiset.map_id _)
      obtain ⟨p, hp, rfl⟩ := Multiset.mem_map.1 hj
      have hpq : p ≠ q := hq ▸ (mem_others.1 hp).2
      simp only [Prod.map, id, crFix N p (fun h => hpq h.2.2) (by omega),
        crFix (N + 1) p (by omega) le_rfl]
    have hx : (lx (Fin.last m) s (ρ N) (ρ (N + 1))).map (cr cq N) =
        kink (ρ N m') (ρ (N + 1) m') (ρ (N + 1) q) (ρ 0 q) (!s) s := by
      have f1 := crFix N m' (fun h => hm'q h.2.2) (by omega)
      have f2 := crFix (N + 1) m' (by omega) le_rfl
      have f3 := crFix (N + 1) q (by omega) le_rfl
      cases s <;> simp [lx, kink, Crossing.map, hq, f1, f2, f3, crN, m']
    rw [map_add, map_add, hw, hi]
    have ht : kinkTurn (!s) s = 1 := by cases s <;> rfl
    rw [ht]
    refine code_ext ?_ ?_
    · simp only [lc, Code.map, cd, add_xs, Multiset.map_singleton, hx, ic, R, ofXs, ofJs, add_zero,
        zero_add, Multiset.map_zero]
      try abel
    · simp only [lc, Code.map, cd, add_js, Multiset.map_singleton, ic, R, ofXs, ofJs, add_zero,
        zero_add, Multiset.map_zero, lj]
      rw [show (others (Fin.last m : Fin (m + 1))).map (fun p => (ρ N p, ρ (N + 1) p, (0 : ℤ))) = J from rfl,
        hJ, univ_cs, Multiset.map_add, Multiset.map_map, Multiset.map_singleton]
      simp only [Cl, Function.comp_def]
      abel
  rw [e2]
  have hRq : ∀ j, j ≤ N + 1 → ¬ R.Occurs (ρ j q) := by
    intro j hj h
    rw [occurs_add, occurs_add] at h
    rcases h with (h | ⟨_, h, _⟩ | ⟨jj, hjj, hm⟩) | ⟨_, h, _⟩ | ⟨jj, hjj, hm⟩
    · obtain ⟨j', p, hj', e⟩ := occurs_wc h
      exact Fin.castSucc_ne_last p ((hρ _ _ _ _ hj (by omega) e).2.symm)
    · simp [cd] at h
    · obtain ⟨p, hp, rfl⟩ := Multiset.mem_map.1 (show jj ∈ J from hjj)
      have hpq : p ≠ q := hq ▸ (mem_others.1 hp).2
      rcases hm with e | e
      · exact hpq (hρ _ _ _ _ (by omega) hj e).2
      · exact hpq (hρ _ _ _ _ (by omega) hj e).2
    · simp [cd] at h
    · obtain ⟨p, _, rfl⟩ := Multiset.mem_map.1 (show jj ∈ Cl from hjj)
      rcases hm with e | e
      · exact Fin.castSucc_ne_last p (hρ _ _ _ _ (by omega) hj e).2
      · exact Fin.castSucc_ne_last p (hρ _ _ _ _ (by omega) hj e).2
  have nq : ∀ j j', j ≤ N + 1 → j' ≤ N + 1 → ρ j m' ≠ ρ j' q := fun j j' hj hj' e =>
    hm'q (hρ _ _ _ _ hj hj' e).2
  have c2 := ReidemeisterEquiv.of_move (Move.r1 R (ρ N m') (ρ (N + 1) m') (ρ (N + 1) q) (ρ 0 q) (!s) s
    (hRq _ le_rfl) (hRq 0 (by omega)) (fun e => by have := (hρ _ _ _ _ le_rfl (by omega) e).1; omega)
    (by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq]
      exact ⟨⟨nq _ _ (by omega) le_rfl, nq _ _ (by omega) (by omega)⟩,
        ⟨nq _ _ le_rfl le_rfl, nq _ _ le_rfl (by omega)⟩⟩))
  refine c2.symm.trans ?_
  have fr : ∀ p q', ρ' (N + 1) p = ρ' (N + 1) q' → p = q' := fun p q' e =>
    Fin.castSucc_injective _ (hρ _ _ _ _ le_rfl le_rfl e).2
  have c3 := mrgRow (wc w ρ') (List.finRange (m + 1)) (List.nodup_finRange _) (ρ' N) (ρ' (N + 1)) (ρ' 0) 0 1
    (fun p _ q' _ e => fr p q' e)
    (fun p _ h => by
      obtain ⟨j, p', hj, e⟩ := occurs_wc h
      have := (hρ _ _ _ _ le_rfl (by omega) e).1; omega)
    (fun p _ q' _ e => by have := (hρ _ _ _ _ le_rfl (by omega) e).1; omega)
    (fun p _ q' _ e => by have := (hρ _ _ _ _ le_rfl (by omega) e).1; omega)
  refine c3.of_eq ?_ ?_
  · have h1 := others_last_split (fun p => (ρ N p, ρ (N + 1) p, (0 : ℤ)))
    have h1' : J + {(ρ N m', ρ (N + 1) m', 0)} =
        ↑((List.finRange (m + 1)).map fun p => (ρ' N p, ρ' (N + 1) p, (0 : ℤ))) :=
      h1.trans (by rw [Fin.univ_val_map, List.ofFn_eq_map]; rfl)
    have h2 : Cl = ↑((List.finRange (m + 1)).map fun p => (ρ' (N + 1) p, ρ' 0 p, (1 : ℤ))) := by
      simp only [Cl]; rw [Fin.univ_val_map, List.ofFn_eq_map]; rfl
    refine code_ext (by simp [R, cd, ofJs]) ?_
    simp only [R, cd, ofJs, add_js]
    rw [← h1', ← h2]
    abel
  · show _ = wc w ρ' + ic 1 (ρ' N) (ρ' 0)
    rw [ic_eq]
    rfl

/-! ### The closure of a braid word -/

omit [DecidableEq E] in
theorem univ_val_succ (n : ℕ) :
    (Finset.univ.val : Multiset (Fin (n + 1))) = 0 ::ₘ (Finset.univ.val : Multiset (Fin n)).map Fin.succ := by
  rw [Fin.univ_succ]; rfl

omit [DecidableEq E] in
/-- The code of a word of letters, level by level. -/
theorem wc_some (l : List (Fin m × Bool)) (ρ : ℕ → Fin (m + 1) → E) :
    wc (l.map some) ρ = cd ((Finset.univ.val : Multiset (Fin l.length)).map fun k =>
        lx (l.get k).1 (l.get k).2 (ρ k) (ρ (k + 1)))
      ((Finset.univ.val : Multiset (Fin l.length)).bind fun k => lj (l.get k).1 (ρ k) (ρ (k + 1))) := by
  induction l generalizing ρ with
  | nil => exact code_ext (by simp [wc, cd]) (by simp [wc, cd])
  | cons x l ih =>
    rw [List.map_cons, wc, ih]
    have e : ∀ k : Fin l.length, sh ρ 1 k = ρ (k.succ : ℕ) := fun k => by
      simp [sh, Nat.add_comm]
    have e' : ∀ k : Fin l.length, sh ρ 1 (k + 1) = ρ ((k.succ : ℕ) + 1) := fun k => by
      simp [sh, Nat.add_comm, Nat.add_assoc]
    refine code_ext ?_ ?_
    · simp only [lc, cd, add_xs, List.length_cons, univ_val_succ, Multiset.map_cons, Multiset.map_map,
        Function.comp_def, e, e', List.get_cons_succ, ← Multiset.singleton_add]
      rw [Multiset.map_add, Multiset.map_singleton, Multiset.map_map]
      rfl
    · simp only [lc, cd, add_js, List.length_cons, univ_val_succ, Multiset.cons_bind, Multiset.bind_map,
        e, e', List.get_cons_succ]
      try rfl

/-- **The braid closure is the closure of the word** with its canonical rows. -/
theorem braidClosure_eq (l : List (Fin m × Bool)) : braidClosure l = clo (l.map some) (can l.length) := by
  have h1 : ∀ k : Fin l.length, can (m := m) l.length k = fun p => (k.castSucc, p) := fun k =>
    funext fun p => Prod.ext (Fin.ext (by simp [can])) rfl
  have h2 : ∀ k : Fin l.length, can (m := m) l.length (k + 1) = fun p => (k.succ, p) := fun k =>
    funext fun p => Prod.ext (Fin.ext (by simp [can]; omega)) rfl
  rw [clo, wc_some, List.length_map]
  refine code_ext ?_ ?_
  · simp only [braidClosure, add_xs, cd, ic, add_zero]
    refine Multiset.map_congr rfl fun k _ => ?_
    rw [h1, h2]
    cases (l.get k).2 <;> try rfl
  · simp only [braidClosure, add_js, cd, ic]
    congr 1
    · refine Multiset.bind_congr fun k _ => ?_
      rw [h1, h2]
      try rfl
    · refine Multiset.map_congr rfl fun p _ => ?_
      simp only [can, Nat.min_self, Nat.zero_min]
      rfl

end Markov

end PLDiagram
