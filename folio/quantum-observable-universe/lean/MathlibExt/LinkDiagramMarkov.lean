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
    · refine code_ext ?_ ?_ <;> simp [cd, ofXs, ofJs, ← Multiset.singleton_add] <;> abel
  · have mv := Move.r2par (R + cd 0 J) (T i.castSucc) (B i.castSucc) (T i.succ) (B i.succ)
      (M i.succ) (M i.castSucc) true hM' hM hne.symm (by
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq]
        exact ⟨⟨hbd.1.2, hbd.1.1⟩, ⟨hbd.2.1.2, hbd.2.1.1⟩, ⟨hbd.2.2.1.2, hbd.2.2.1.1⟩,
          ⟨hbd.2.2.2.2, hbd.2.2.2.1⟩⟩)
    refine (ReidemeisterEquiv.of_move mv).symm.of_eq ?_ ?_
    · refine code_ext ?_ ?_ <;> simp [cd, ofXs, ofJs, bigonPar, lx, ← Multiset.singleton_add] <;> abel
    · refine code_ext ?_ ?_ <;> simp [cd, ofXs, ofJs, ← Multiset.singleton_add] <;> abel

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

end Markov

end PLDiagram
