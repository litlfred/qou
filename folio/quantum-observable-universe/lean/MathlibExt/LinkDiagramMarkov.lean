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

end Markov

end PLDiagram
