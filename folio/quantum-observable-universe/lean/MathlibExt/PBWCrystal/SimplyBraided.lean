import MathlibExt.PBWCrystal.Bracketing

/-!
# The bracketing rule for simply braided words

Let `w` be a reduced word of the longest element in types `A` to `F`, and let `c` give a label to each positive root. By Saito's theorem the PBW monomials of `w`
with these labels are the elements of `B(∞)`. The word is *simply braided* for a letter `i` (`Simply`) if braid moves lead from it to a word that
starts with `i`, and each of them exchanges two commuting letters or has `α_i` as the last of its roots. Let `Δ₁, …, Δ_k` be the rank 2 root systems of the
moves of the second kind, and `c^ℓ` the labels of the roots of `Δ_ℓ` other than `α_i`. The string of brackets is
`)^{ε_i(c^k)} (^{φ_i(c^k)} ⋯ )^{ε_i(c^1)} (^{φ_i(c^1)} )^{c_{α_i}}` (`brackets`).

**Theorem** (`theorem_4_5`; Salisbury–Schultze–Tingley, Theorem 4.5). If the leftmost uncancelled `(` comes from `Δ_ℓ`, then `f̃_i` replaces `c^ℓ` by `f̃_i(c^ℓ)`.
If every `(` is cancelled, then `f̃_i` raises the label of `α_i` by one.

*Proof.* Induction on the number of moves (`chain`). For a word that starts with `i` there are no `(`, and `f̃_i` raises the first label, which is the label of `α_i`.
An exchange of two commuting letters changes no label. Let the first move `M` be of the second kind, with root system `Δ₁`. It
changes only labels in `Δ₁`, and turns `c_{α_i}` into the number of uncancelled `)` in `)^{ε_i(c^1)} (^{φ_i(c^1)} )^{c_{α_i}}`. The other `Δ_ℓ` meet `Δ₁` only in `α_i`: they
are different from `Δ₁`, because after `M` the root `α_i` comes before the other roots of `Δ₁`, and no later move changes this. So the brackets of
`Δ₂, …, Δ_k` are the same for `c` and `M c`, and the same of them are cancelled. If one of their `(` is left, the theorem for `M c` changes labels in one `Δ_ℓ`, `ℓ ≥ 2`, and `M` does
not interfere (`mv_act`). If none is left, `f̃_i` raises the label of `α_i` in `M c`, and going back with `M` gives `f̃_i` in the rank 2 system `Δ₁` (`Block.raise`),
which is the rule for `Δ₁` (`rule_cons`). ∎

The definition in the paper writes `⟨α_i^∨, wt(c)⟩ + ε_i(c^ℓ) + ε_i^*(c^ℓ)` for the number of `(`. The weight must be that of `c^ℓ`, and `ε_i^*(c^ℓ) = 0` because `α_i` is the last root of
`Δ_ℓ` and has label `0` in `c^ℓ` (`Block.phi`).

-- Ref: Salisbury, Schultze, Tingley, *Combinatorial descriptions of the crystal structure on certain PBW bases*, arXiv 1606.01978, §4.1
-/

namespace QuantumWeight.PBWCrystal

open UqMinus UqSl2Mod Weyl Weyl.PosDef Submodule Lusztig

namespace Bracketing

variable {I : Type*} [Fintype I] [DecidableEq I] (C : SymmCartan I)

/-! ### Data indexed by roots -/

/-- The roots `g(α_{i₁}), g(s_{i₁} α_{i₂}), …` of a word. -/
def rts : ((I → ℤ) →ₗ[ℤ] (I → ℤ)) → List I → List (I → ℤ)
  | _, [] => []
  | g, i :: w => g (Weyl.e i) :: rts (g ∘ₗ Weyl.s C i) w

/-- The letters of a word with the labels that `c` gives to its roots. -/
def lab (c : (I → ℤ) → ℕ) : ((I → ℤ) →ₗ[ℤ] (I → ℤ)) → List I → List (I × ℕ)
  | _, [] => []
  | g, i :: w => (i, c (g (Weyl.e i))) :: lab c (g ∘ₗ Weyl.s C i) w

/-- The data on the word `w` for labels `c` of the positive roots: the letter `i_k` has the label of `s_{i₁} ⋯ s_{i_{k-1}} α_{i_k}`. -/
abbrev labels (w : List I) (c : (I → ℤ) → ℕ) : List (I × ℕ) := lab C c LinearMap.id w

variable {C}

theorem rts_append (g : (I → ℤ) →ₗ[ℤ] (I → ℤ)) (u v : List I) : rts C g (u ++ v) = rts C g u ++ rts C (g ∘ₗ Weyl.act C u) v := by
  induction u generalizing g with
  | nil => rfl
  | cons a u ih => rw [List.cons_append, rts, rts, ih, act_cons]; rfl

theorem lab_append (c : (I → ℤ) → ℕ) (g : (I → ℤ) →ₗ[ℤ] (I → ℤ)) (u v : List I) :
    lab C c g (u ++ v) = lab C c g u ++ lab C c (g ∘ₗ Weyl.act C u) v := by
  induction u generalizing g with
  | nil => rfl
  | cons a u ih => rw [List.cons_append, lab, lab, ih, act_cons]; rfl

theorem lab_fst (c : (I → ℤ) → ℕ) (g : (I → ℤ) →ₗ[ℤ] (I → ℤ)) (w : List I) : (lab C c g w).map Prod.fst = w := by
  induction w generalizing g with
  | nil => rfl
  | cons a u ih => rw [lab, List.map_cons, ih]

theorem lab_congr {c c' : (I → ℤ) → ℕ} {g : (I → ℤ) →ₗ[ℤ] (I → ℤ)} {w : List I} (h : ∀ γ ∈ rts C g w, c γ = c' γ) :
    lab C c g w = lab C c' g w := by
  induction w generalizing g with
  | nil => rfl
  | cons a u ih => rw [lab, lab, h _ (by simp [rts]), ih fun γ hγ => h γ (by simp [rts, hγ])]

theorem rts_map (h g : (I → ℤ) →ₗ[ℤ] (I → ℤ)) (w : List I) : rts C (h ∘ₗ g) w = (rts C g w).map h := by
  induction w generalizing g with
  | nil => rfl
  | cons a u ih => rw [rts, rts, List.map_cons, LinearMap.comp_assoc, ih]; rfl

theorem mem_rts {g : (I → ℤ) →ₗ[ℤ] (I → ℤ)} {w : List I} {γ : I → ℤ} (h : γ ∈ rts C g w) :
    ∃ u a v, w = u ++ a :: v ∧ γ = g (Weyl.act C u (Weyl.e a)) := by
  induction w generalizing g with
  | nil => simp [rts] at h
  | cons a w ih =>
    rcases List.mem_cons.1 h with rfl | h
    · exact ⟨[], a, w, rfl, rfl⟩
    · obtain ⟨u, b, v, rfl, rfl⟩ := ih h
      exact ⟨a :: u, b, v, rfl, rfl⟩

/-- The roots of a reduced word are positive. -/
theorem rts_nonneg (H : PosDef C) {w : List I} (hw : Red C w) {γ : I → ℤ} (h : γ ∈ rts C LinearMap.id w) : 0 ≤ γ := by
  obtain ⟨u, a, v, rfl, rfl⟩ := mem_rts h
  have : Red C (u ++ [a]) := Red.left (m := v) (by simpa using hw)
  exact (H.red_snoc.1 this).2

/-- The roots of a reduced word are distinct. -/
theorem rts_nodup (H : PosDef C) {w : List I} (hw : Red C w) : (rts C LinearMap.id w).Nodup := by
  induction w with
  | nil => simp [rts]
  | cons a w ih =>
    have hw' : Red C w := Red.right (l := [a]) hw
    have e1 : rts C (LinearMap.id ∘ₗ Weyl.s C a) w = (rts C LinearMap.id w).map (Weyl.s C a) := by
      rw [← rts_map]; rfl
    have hinv : ∀ v, Weyl.s C a (Weyl.s C a v) = v := fun v => LinearMap.congr_fun (s_s (C := C) a) v
    rw [rts, List.nodup_cons, e1]
    refine ⟨fun h => ?_, (ih hw').map fun x y h => by rw [← hinv x, h, hinv]⟩
    obtain ⟨γ, hγ, h⟩ := List.mem_map.1 h
    have h1 : γ = -Weyl.e a := by rw [← hinv γ, h]; exact s_e a
    have h2 := rts_nonneg H hw' hγ a
    rw [h1] at h2; simp [Weyl.e] at h2

/-- Every data on a reduced word come from labels of the roots. -/
theorem labels_surjective (H : PosDef C) {w : List I} (hw : Red C w) (x : List (I × ℕ)) (hx : x.map Prod.fst = w) :
    ∃ c, labels C w c = x := by
  suffices key : ∀ (g : (I → ℤ) →ₗ[ℤ] (I → ℤ)), (rts C g w).Nodup → ∃ c, lab C c g w = x from key _ (rts_nodup H hw)
  clear hw
  induction x generalizing w with
  | nil => subst hx; exact fun g _ => ⟨0, rfl⟩
  | cons p x ih =>
    subst hx
    intro g hg
    rw [List.map_cons, rts, List.nodup_cons] at hg
    obtain ⟨c, hc⟩ := ih rfl _ hg.2
    refine ⟨fun γ => if γ = g (Weyl.e p.1) then p.2 else c γ, ?_⟩
    rw [List.map_cons, lab, if_pos rfl]
    congr 1
    exact (lab_congr fun γ hγ => if_neg fun e => hg.1 (by rw [e] at hγ; exact hγ)).trans hc

/-! ### Simply braided words -/

variable (C) in
/-- The word is *simply braided* for `i`: braid moves lead to a word that starts with `i`, and each of them exchanges two commuting letters or has `α_i`
as the last of its roots. The list has the rank 2 root systems of the moves of the second kind, the first move first. -/
inductive Simply (i : I) : List I → List (Block I) → Prop
  | front (m : List I) : Simply i (i :: m) []
  | two (u v : List I) (a b : I) (L : List (Block I)) (hab : a ≠ b) (h : C.A a b = 0) :
      Simply i (u ++ [b, a] ++ v) L → Simply i (u ++ [a, b] ++ v) L
  | simple (u v : List I) (a b : I) (L : List (Block I)) (h : C.A a b = -1) (h' : C.A b a = -1)
      (hr : Weyl.act C (u ++ [a, b]) (Weyl.e a) = Weyl.e i) :
      Simply i (u ++ [b, a, b] ++ v) L → Simply i (u ++ [a, b, a] ++ v) (.simple (Weyl.act C u (Weyl.e a)) :: L)
  | short (u v : List I) (a b : I) (L : List (Block I)) (h : C.A a b = -1) (h' : C.A b a = -2)
      (hr : Weyl.act C (u ++ [a, b, a]) (Weyl.e b) = Weyl.e i) :
      Simply i (u ++ [b, a, b, a] ++ v) L → Simply i (u ++ [a, b, a, b] ++ v) (.short (Weyl.act C u (Weyl.e a)) :: L)
  | long (u v : List I) (a b : I) (L : List (Block I)) (h : C.A a b = -2) (h' : C.A b a = -1)
      (hr : Weyl.act C (u ++ [a, b, a]) (Weyl.e b) = Weyl.e i) :
      Simply i (u ++ [b, a, b, a] ++ v) L → Simply i (u ++ [a, b, a, b] ++ v) (.long (Weyl.act C u (Weyl.e a)) :: L)

/-- A word that starts with `a, b, a` for a simple bond is simply braided for `b`. -/
theorem simply_three (a b : I) (v : List I) (h : C.A a b = -1) (h' : C.A b a = -1) :
    Simply C b (a :: b :: a :: v) [.simple (Weyl.e a)] :=
  .simple [] v a b [] h h' (ss_one h h') (.front (a :: b :: v))

variable (C) in
/-- The brackets of the blocks `ℓ₁, …, ℓ_k`, in the order `ℓ_k, …, ℓ₁`: `ε_i(c^ℓ)` times `)`, then `φ_i(c^ℓ)` times `(`. -/
def outer (i : I) (L : List (Block I)) (c : (I → ℤ) → ℕ) : List (Option (Block I)) :=
  L.reverse.flatMap fun ℓ => .replicate (ℓ.eps (Weyl.e i) c) none ++ .replicate (ℓ.phi C i c) (some ℓ)

variable (C) in
/-- The string of brackets `S_i(c)` of the paper. Each `(` has its block as label. -/
def brackets (i : I) (L : List (Block I)) (c : (I → ℤ) → ℕ) : List (Option (Block I)) :=
  outer C i L c ++ .replicate (c (Weyl.e i)) none

variable (C) in
/-- The bracketing rule: if the leftmost uncancelled `(` comes from the block `ℓ`, then `c^ℓ` is replaced by `f̃_i(c^ℓ)`. If there is none, the label of `α_i`
is raised by one. -/
def rule (i : I) (L : List (Block I)) (c : (I → ℤ) → ℕ) : (I → ℤ) → ℕ :=
  match (cancel (brackets C i L c)).2.head? with
  | some ℓ => ℓ.act (Weyl.e i) c
  | none => up (Weyl.e i) c

variable {i : I}

/-- Changes in different blocks do not interfere. -/
theorem mv_act {ℓ ℓ' : Block I} (h : ℓ.Ok C i) (h' : ℓ'.Ok C i) (hb : ℓ.base ≠ ℓ'.base) (c : (I → ℤ) → ℕ) :
    ℓ.mv (Weyl.e i) (ℓ'.act (Weyl.e i) (ℓ.mv (Weyl.e i) c)) = ℓ'.act (Weyl.e i) c := by
  have d1 : ∀ γ ∈ ℓ.pts (Weyl.e i), γ ∉ ℓ'.pts (Weyl.e i) := fun γ hγ => Block.disj h h' hb hγ
  have d2 : ∀ γ ∈ ℓ'.pts (Weyl.e i), γ ∉ ℓ.pts (Weyl.e i) := fun γ hγ hγ' => d1 γ hγ' hγ
  have a' : Weyl.e i ∉ ℓ'.pts (Weyl.e i) := fun hc => Block.ne_alpha h' hc rfl
  have key : ∀ γ, (γ = Weyl.e i ∨ γ ∈ ℓ.pts (Weyl.e i)) → ℓ.mv (Weyl.e i) (ℓ'.act (Weyl.e i) (ℓ.mv (Weyl.e i) c)) γ = c γ := fun γ hγ => by
    rw [Block.mv_congr (c' := ℓ.mv (Weyl.e i) c) (Block.act_off a') (fun δ hδ => Block.act_off (d1 δ hδ)) hγ, Block.mv_mv h]
  refine Block.ext_on ℓ (Weyl.e i) ?_ (fun γ hγ => ?_) fun γ h1 h2 => ?_
  · rw [key _ (.inl rfl), Block.act_off a']
  · rw [key _ (.inr hγ), Block.act_off (d1 γ hγ)]
  · rw [Block.mv_off h1 h2]
    by_cases h3 : γ ∈ ℓ'.pts (Weyl.e i)
    · exact Block.act_congr (fun δ hδ => Block.mv_off (Block.ne_alpha h' hδ) (d2 δ hδ)) h3 h1
    · rw [Block.act_off h3, Block.act_off h3, Block.mv_off h1 h2]

theorem outer_cons (ℓ : Block I) (L : List (Block I)) (c : (I → ℤ) → ℕ) : outer C i (ℓ :: L) c
    = outer C i L c ++ (.replicate (ℓ.eps (Weyl.e i) c) none ++ .replicate (ℓ.phi C i c) (some ℓ)) := by
  simp [outer]

theorem mem_brackets {ℓ : Block I} {L : List (Block I)} {c : (I → ℤ) → ℕ} (h : some ℓ ∈ brackets C i L c) : ℓ ∈ L := by
  simp only [brackets, outer, List.mem_append, List.mem_flatMap, List.mem_reverse, List.mem_replicate] at h
  aesop

/-- The rule for the first block and the other blocks. -/
theorem rule_cons {ℓ : Block I} {L : List (Block I)} (h : ℓ.Ok C i) (hL : ∀ ℓ' ∈ L, ℓ'.Ok C i ∧ ℓ'.base ≠ ℓ.base) (c : (I → ℤ) → ℕ) :
    ℓ.mv (Weyl.e i) (rule C i L (ℓ.mv (Weyl.e i) c)) = rule C i (ℓ :: L) c := by
  have e0 : outer C i L (ℓ.mv (Weyl.e i) c) = outer C i L c := by
    unfold outer
    refine List.flatMap_congr fun ℓ' hℓ' => ?_
    obtain ⟨h1, h2⟩ := hL ℓ' (List.mem_reverse.1 hℓ')
    have h3 : ∀ γ ∈ ℓ'.pts (Weyl.e i), ℓ.mv (Weyl.e i) c γ = c γ :=
      fun γ hγ => Block.mv_off (Block.ne_alpha h1 hγ) (Block.disj h1 h h2 hγ)
    rw [Block.eps_congr h3, Block.phi_congr h3]
  have e1 : cancel (.replicate (ℓ.eps (Weyl.e i) c) none ++ (.replicate (ℓ.phi C i c) (some ℓ) ++ .replicate (c (Weyl.e i)) none))
      = (ℓ.mv (Weyl.e i) c (Weyl.e i), .replicate (ℓ.phi C i c - c (Weyl.e i)) ℓ) := by
    have e2 := cancel_close (c (Weyl.e i)) ([] : List (Option (Block I)))
    simp only [List.append_nil, cancel, Nat.add_zero] at e2
    rw [cancel_close, cancel_open, e2, Block.mv_alpha h]; simp
  have e3 : (cancel (brackets C i (ℓ :: L) c)).2
      = (cancel (brackets C i L (ℓ.mv (Weyl.e i) c))).2 ++ .replicate (ℓ.phi C i c - c (Weyl.e i)) ℓ := by
    rw [brackets, outer_cons, List.append_assoc, List.append_assoc, cancel_append, e1, brackets, e0]
  unfold rule
  rw [e3]
  cases h4 : (cancel (brackets C i L (ℓ.mv (Weyl.e i) c))).2 with
  | nil =>
    simp only [List.head?_nil, List.nil_append]
    rw [Block.raise h]
    split
    · rw [Nat.sub_eq_zero_of_le ‹_›]; rfl
    · obtain ⟨n, hn⟩ : ∃ n, ℓ.phi C i c - c (Weyl.e i) = n + 1 := ⟨ℓ.phi C i c - c (Weyl.e i) - 1, by omega⟩
      rw [hn]; rfl
  | cons ℓ' l =>
    have h5 : ℓ' ∈ L := mem_brackets (C := C) (i := i) (mem_cancel (l := brackets C i L (ℓ.mv (Weyl.e i) c)) (by rw [h4]; simp))
    exact mv_act h (hL _ h5).1 (hL _ h5).2.symm c

/-- `β` comes before the first `α` in a list of roots. -/
def Bef (α β : I → ℤ) : List (I → ℤ) → Prop
  | [] => False
  | x :: l => x ≠ α ∧ (β = x ∨ Bef α β l)

omit [Fintype I] [DecidableEq I] in
theorem bef_append {α β : I → ℤ} {l m : List (I → ℤ)} : Bef α β (l ++ m) ↔ Bef α β l ∨ α ∉ l ∧ Bef α β m := by
  induction l with
  | nil => simp [Bef]
  | cons x l ih =>
    simp only [List.cons_append, Bef, ih, List.mem_cons, not_or]
    have : ¬α = x ↔ x ≠ α := by rw [eq_comm]
    tauto

omit [Fintype I] [DecidableEq I] in
theorem Bef.mem {α β : I → ℤ} {l : List (I → ℤ)} (h : Bef α β l) : β ∈ l := by
  induction l with
  | nil => exact h.elim
  | cons x l ih =>
    rcases h.2 with rfl | h
    · simp
    · exact .tail _ (ih h)

variable (C) in
/-- What the induction shows: moves lead from the data to data on a word that starts with `i`, and from there, with the first label raised, to the
data that the rule gives. -/
def Chain (i : I) (w : List I) (L : List (Block I)) : Prop :=
  (∀ ℓ ∈ L, ℓ.Ok C i ∧ Bef (Weyl.e i) ℓ.base (rts C LinearMap.id w)) ∧
  ∀ c, ∃ n t, Relation.ReflTransGen (Mv C) (labels C w c) ((i, n) :: t) ∧
    Relation.ReflTransGen (Mv C) ((i, n + 1) :: t) (labels C w (rule C i L c))

theorem chain_front (H : PosDef C) {m : List I} (hw : Red C (i :: m)) : Chain C i (i :: m) [] := by
  refine ⟨by simp, fun c => ⟨c (Weyl.e i), lab C c (Weyl.s C i) m, .refl, ?_⟩⟩
  have h1 : rule C i [] c = up (Weyl.e i) c := by
    have e2 := cancel_close (c (Weyl.e i)) ([] : List (Option (Block I)))
    simp only [List.append_nil, cancel, Nat.add_zero] at e2
    rw [rule, brackets, outer, List.reverse_nil, List.flatMap_nil, List.nil_append, e2]; rfl
  have h2 := rts_nodup H hw
  rw [rts, List.nodup_cons] at h2
  have h3 : labels C (i :: m) (rule C i [] c) = (i, c (Weyl.e i) + 1) :: lab C c (Weyl.s C i) m := by
    rw [h1, labels, lab]
    congr 1
    · exact congrArg (Prod.mk i) (if_pos rfl)
    · exact lab_congr fun γ hγ => if_neg fun e => h2.1 (by rw [e] at hγ; exact hγ)
  rw [h3]

/-- A move with more than two roots. -/
theorem chain_block {w w' : List I} {U V : List (I → ℤ)} {ℓ : Block I} {L : List (Block I)} (hn : (rts C LinearMap.id w).Nodup)
    (h1 : rts C LinearMap.id w = U ++ (ℓ.pts (Weyl.e i) ++ [Weyl.e i]) ++ V)
    (h2 : rts C LinearMap.id w' = U ++ (Weyl.e i :: (ℓ.pts (Weyl.e i)).reverse) ++ V) (hok : ℓ.Ok C i)
    (m1 : ∀ c, Mv C (labels C w c) (labels C w' (ℓ.mv (Weyl.e i) c))) (m2 : ∀ c, Mv C (labels C w' c) (labels C w (ℓ.mv (Weyl.e i) c)))
    (h : Chain C i w' L) : Chain C i w (ℓ :: L) := by
  have hb : ℓ.base ∈ ℓ.pts (Weyl.e i) := by cases ℓ <;> simp [Block.base, Block.pts]
  have hbef : Bef (Weyl.e i) ℓ.base (ℓ.pts (Weyl.e i) ++ [Weyl.e i]) := by
    have := Block.ne_alpha hok hb
    cases ℓ <;> exact ⟨this, .inl rfl⟩
  rw [h1, List.append_assoc, List.nodup_append] at hn
  have hU : ∀ ℓ' ∈ L, Bef (Weyl.e i) ℓ'.base U := fun ℓ' hℓ' => by
    have := (h.1 ℓ' hℓ').2
    rw [h2, List.append_assoc, bef_append] at this
    exact this.resolve_right fun h => h.2.1 rfl
  refine ⟨fun ℓ' hℓ' => ?_, fun c => ?_⟩
  · rw [h1, List.append_assoc, bef_append, bef_append]
    rcases List.mem_cons.1 hℓ' with rfl | hℓ'
    · exact ⟨hok, .inr ⟨fun hc => hn.2.2 _ hc _ (by simp) rfl, .inl hbef⟩⟩
    · exact ⟨(h.1 ℓ' hℓ').1, .inl (hU ℓ' hℓ')⟩
  · obtain ⟨n, t, h3, h4⟩ := h.2 (ℓ.mv (Weyl.e i) c)
    refine ⟨n, t, .head (m1 c) h3, ?_⟩
    rw [← rule_cons hok (fun ℓ' hℓ' => ⟨(h.1 ℓ' hℓ').1, fun e => hn.2.2 _ (hU ℓ' hℓ').mem _ (by simp [e, hb]) rfl⟩) c]
    exact .tail h4 (m2 _)

theorem Block.Ok.op_base {ℓ : Block I} (h : ℓ.Ok C i) : op C ℓ.base i = -1 ∨ op C ℓ.base i = -2 := by
  cases ℓ with
  | simple β => exact .inl h.2.1
  | short β => exact .inr h.2.1
  | long β => exact .inl h.2.1

theorem chain_two {u v : List I} {a b : I} {L : List (Block I)} (hab : a ≠ b) (h0 : C.A a b = 0)
    (h : Chain C i (u ++ [b, a] ++ v) L) : Chain C i (u ++ [a, b] ++ v) L := by
  have h0' : C.A b a = 0 := zero_symm h0
  have ht : Weyl.act C (u ++ [a, b]) = Weyl.act C (u ++ [b, a]) := (by simpa using Move.two (C := C) u [] a b hab h0 : Move C _ _).act.1
  have r : ∀ x y : I, C.A x y = 0 → rts C LinearMap.id (u ++ [x, y] ++ v) = rts C LinearMap.id u ++
      ([Weyl.act C u (Weyl.e x), Weyl.act C u (Weyl.e y)] ++ rts C (Weyl.act C (u ++ [x, y])) v) := fun x y hxy => by
    rw [rts_append, rts_append, List.append_assoc, rts, rts, rts, LinearMap.comp_apply, LinearMap.comp_apply, s_zero hxy]; rfl
  have l : ∀ x y : I, C.A x y = 0 → ∀ c, labels C (u ++ [x, y] ++ v) c = labels C u c ++
      [(x, c (Weyl.act C u (Weyl.e x))), (y, c (Weyl.act C u (Weyl.e y)))] ++ lab C c (Weyl.act C (u ++ [x, y])) v := fun x y hxy c => by
    rw [labels, lab_append, lab_append, lab, lab, lab, LinearMap.comp_apply, LinearMap.comp_apply, s_zero hxy]; rfl
  refine ⟨fun ℓ hℓ => ?_, fun c => ?_⟩
  · obtain ⟨h1, h2⟩ := h.1 ℓ hℓ
    refine ⟨h1, ?_⟩
    rw [r _ _ h0', bef_append] at h2
    rw [r _ _ h0, bef_append, ht]
    refine h2.imp_right fun h2 => ⟨h2.1, ?_⟩
    obtain ⟨h2, h3⟩ := h2
    obtain ⟨h3, h4⟩ := h3
    have h5 : Weyl.act C u (Weyl.e a) ≠ Weyl.e i := fun e => by
      rcases h4 with h4 | h4
      · have h6 := act_form (C := C) u (Weyl.e a) (Weyl.e b)
        rw [e, e_dot, e_dot, mul_e, h0, ← h4] at h6
        have := d_pos' (C := C) i
        rcases h1.op_base with h7 | h7 <;> rw [h7] at h6 <;> omega
      · exact h4.1 e
    refine ⟨h5, ?_⟩
    rcases h4 with h4 | ⟨-, h4 | h4⟩
    · exact .inr ⟨h3, .inl h4⟩
    · exact .inl h4
    · exact .inr ⟨h3, .inr h4⟩
  · obtain ⟨n, t, h3, h4⟩ := h.2 c
    refine ⟨n, t, .head ?_ h3, .tail h4 ?_⟩
    · rw [l _ _ h0, l _ _ h0', ht]; exact .two _ _ a b hab h0 _ _
    · rw [l _ _ h0, l _ _ h0', ht]; exact .two _ _ b a hab.symm h0' _ _

/-- The simple roots of the rank 2 root system of a move, in the root system of `C`. -/
theorem base_facts {u : List I} {a b : I} (h : Weyl.act C u (Weyl.e b) = Weyl.e i) : (∀ v : I → ℤ, Weyl.act C u (Weyl.e a) ≠ (2 : ℤ) • v) ∧
    op C (Weyl.act C u (Weyl.e a)) i = C.A b a ∧ Weyl.act C u (Weyl.e a) ⬝[C] Weyl.act C u (Weyl.e a) = 2 * C.d a ∧
    Weyl.e i ⬝[C] Weyl.e i = 2 * C.d b ∧ (C.d a : ℤ) * C.A a b = C.d b * C.A b a := by
  have h1 : Weyl.e i ⬝[C] Weyl.e i = 2 * C.d b := by rw [← h, act_form, e_dot, Block.op_e]; ring
  have h2 : (2 : ℤ) * C.d i = 2 * C.d b := by rw [← h1, e_dot, Block.op_e]; ring
  refine ⟨fun v hv => ?_, ?_, by rw [act_form, e_dot, Block.op_e]; ring, h1, C.symm a b⟩
  · have h3 := LinearMap.congr_fun (act_reverse (C := C) u.reverse) (Weyl.e a)
    rw [List.reverse_reverse, LinearMap.comp_apply, hv, map_smul] at h3
    have := congrFun h3 a
    simp only [Pi.smul_apply, smul_eq_mul, LinearMap.id_apply, Weyl.e, Pi.single_eq_same] at this; omega
  · have h3 := act_form (C := C) u (Weyl.e b) (Weyl.e a)
    rw [h, e_dot, e_dot, mul_e, show (C.d i : ℤ) = C.d b by omega] at h3
    exact mul_left_cancel₀ (d_pos' (C := C) b).ne' h3

/-- A move with more than two roots, inside a word. -/
theorem chain_move (H : PosDef C) {u v p p' : List I} {ℓ : Block I} {L : List (Block I)} (hw : Red C (u ++ p ++ v))
    (ht : Weyl.act C (u ++ p) = Weyl.act C (u ++ p')) (r1 : rts C (Weyl.act C u) p = ℓ.pts (Weyl.e i) ++ [Weyl.e i])
    (r2 : rts C (Weyl.act C u) p' = Weyl.e i :: (ℓ.pts (Weyl.e i)).reverse) (hok : ℓ.Ok C i)
    (m1 : ∀ c x y, Mv C (x ++ lab C c (Weyl.act C u) p ++ y) (x ++ lab C (ℓ.mv (Weyl.e i) c) (Weyl.act C u) p' ++ y))
    (m2 : ∀ c x y, Mv C (x ++ lab C c (Weyl.act C u) p' ++ y) (x ++ lab C (ℓ.mv (Weyl.e i) c) (Weyl.act C u) p ++ y))
    (h : Chain C i (u ++ p' ++ v) L) : Chain C i (u ++ p ++ v) (ℓ :: L) := by
  have hn := rts_nodup H hw
  have e1 : rts C LinearMap.id (u ++ p ++ v) = rts C LinearMap.id u ++ (ℓ.pts (Weyl.e i) ++ [Weyl.e i]) ++ rts C (Weyl.act C (u ++ p)) v := by
    rw [rts_append, rts_append, ← r1]; rfl
  have e2 : rts C LinearMap.id (u ++ p' ++ v)
      = rts C LinearMap.id u ++ (Weyl.e i :: (ℓ.pts (Weyl.e i)).reverse) ++ rts C (Weyl.act C (u ++ p)) v := by
    rw [rts_append, rts_append, ← r2, ht]; rfl
  have off : ∀ (c : (I → ℤ) → ℕ) γ, γ ∈ rts C LinearMap.id u ∨ γ ∈ rts C (Weyl.act C (u ++ p)) v → ℓ.mv (Weyl.e i) c γ = c γ := fun c γ hγ => by
    rw [e1, List.append_assoc, List.nodup_append, List.nodup_append] at hn
    refine Block.mv_off (fun e => ?_) fun e => ?_
    · rcases hγ with hγ | hγ
      · exact hn.2.2 _ hγ _ (by simp) e
      · exact hn.2.1.2.2 _ (by simp) _ hγ e.symm
    · rcases hγ with hγ | hγ
      · exact hn.2.2 _ hγ _ (by simp [e]) rfl
      · exact hn.2.1.2.2 _ (by simp [e]) _ hγ rfl
  have l : ∀ q c, labels C (u ++ q ++ v) c = labels C u c ++ lab C c (Weyl.act C u) q ++ lab C c (Weyl.act C (u ++ q)) v := fun q c => by
    rw [labels, lab_append, lab_append]; rfl
  refine chain_block hn e1 e2 hok (fun c => ?_) (fun c => ?_) h
  · rw [l, l, ← ht, lab_congr fun γ hγ => off c γ (.inr hγ), labels, labels, lab_congr fun γ hγ => off c γ (.inl hγ)]
    exact m1 c _ _
  · rw [l, l, ← ht, lab_congr fun γ hγ => off c γ (.inr hγ), labels, labels, lab_congr fun γ hγ => off c γ (.inl hγ)]
    exact m2 c _ _

omit [Fintype I] [DecidableEq I] in
theorem A2_swap (x y z : ℕ) : A2.M (z, y, x) = ((A2.M (x, y, z)).2.2, (A2.M (x, y, z)).2.1, (A2.M (x, y, z)).1) := by
  simp only [A2.M, min_comm z x]

theorem chain_simple (H : PosDef C) {u v : List I} {a b : I} {L : List (Block I)} (h1 : C.A a b = -1) (h2 : C.A b a = -1)
    (hr : Weyl.act C (u ++ [a, b]) (Weyl.e a) = Weyl.e i) (hw : Red C (u ++ [a, b, a] ++ v))
    (h : Chain C i (u ++ [b, a, b] ++ v) L) : Chain C i (u ++ [a, b, a] ++ v) (.simple (Weyl.act C u (Weyl.e a)) :: L) := by
  have hr : Weyl.act C u (Weyl.e b) = Weyl.e i := by rw [← hr, act_append]; exact congrArg _ (ss_one h1 h2).symm
  obtain ⟨f1, f2, f3, f4, f5⟩ := base_facts (a := a) hr
  have hok : (Block.simple (Weyl.act C u (Weyl.e a))).Ok C i := ⟨f1, by rw [f2, h2], by rw [f3, f4]; rw [h1, h2] at f5; omega⟩
  have q1 : Weyl.s C a (Weyl.e b) = Weyl.e a + Weyl.e b := by rw [s_one h1, add_comm]
  have q2 : Weyl.s C a (Weyl.s C b (Weyl.e a)) = Weyl.e b := ss_one h1 h2
  have q3 : Weyl.s C b (Weyl.e a) = Weyl.e a + Weyl.e b := s_one h2
  have q4 : Weyl.s C b (Weyl.s C a (Weyl.e b)) = Weyl.e a := ss_one h2 h1
  have hn := Block.distinct hok
  have hs := List.nodup_reverse.2 hn
  simp only [Block.pts, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, List.nodup_cons, List.mem_cons,
    List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true] at hn hs
  refine chain_move H hw (by simpa using Move.three (C := C) u [] a b h1 h2 : Move C _ _).act.1 ?_ ?_ hok (fun c x y => ?_) (fun c x y => ?_) h
  · simp only [rts, LinearMap.comp_apply]; rw [q2, q1, map_add, hr]; rfl
  · simp only [rts, LinearMap.comp_apply]; rw [q4, q3, map_add, hr]; rfl
  · simp only [lab, LinearMap.comp_apply]; rw [q2, q4, q1, q3, map_add, hr]
    simp only [Block.mv, hn, hs, if_true, if_false]
    exact .three x y a b h1 h2 (_, _, _)
  · simp only [lab, LinearMap.comp_apply]; rw [q2, q4, q1, q3, map_add, hr]
    simp only [Block.mv, hn, hs, if_true, if_false]
    have := Mv.three x y b a h2 h1 (c (Weyl.e i), c (Weyl.act C u (Weyl.e a) + Weyl.e i), c (Weyl.act C u (Weyl.e a)))
    rw [A2_swap] at this; exact this

theorem chain_short (H : PosDef C) {u v : List I} {a b : I} {L : List (Block I)} (h1 : C.A a b = -1) (h2 : C.A b a = -2)
    (hr : Weyl.act C (u ++ [a, b, a]) (Weyl.e b) = Weyl.e i) (hw : Red C (u ++ [a, b, a, b] ++ v))
    (h : Chain C i (u ++ [b, a, b, a] ++ v) L) : Chain C i (u ++ [a, b, a, b] ++ v) (.short (Weyl.act C u (Weyl.e a)) :: L) := by
  have q1 : Weyl.s C a (Weyl.e b) = Weyl.e a + Weyl.e b := by rw [s_one h1, add_comm]
  have q2 : Weyl.s C b (Weyl.e a) = Weyl.e a + (2 : ℤ) • Weyl.e b := s_two h2
  have q3 : Weyl.s C a (Weyl.s C b (Weyl.e a)) = Weyl.e a + (2 : ℤ) • Weyl.e b := by rw [q2, map_add, map_smul, q1, s_e]; module
  have q4 : Weyl.s C b (Weyl.s C a (Weyl.e b)) = Weyl.e a + Weyl.e b := by rw [q1, map_add, q2, s_e]; module
  have q5 : Weyl.s C a (Weyl.s C b (Weyl.s C a (Weyl.e b))) = Weyl.e b := by rw [q4, map_add, q1, s_e]; module
  have q6 : Weyl.s C b (Weyl.s C a (Weyl.s C b (Weyl.e a))) = Weyl.e a := by rw [q3, map_add, map_smul, q2, s_e]; module
  have hr : Weyl.act C u (Weyl.e b) = Weyl.e i := by rw [← hr, act_append]; exact congrArg _ q5.symm
  obtain ⟨f1, f2, f3, f4, f5⟩ := base_facts (a := a) hr
  have hok : (Block.short (Weyl.act C u (Weyl.e a))).Ok C i := ⟨f1, by rw [f2, h2], by rw [f3, f4]; rw [h1, h2] at f5; omega⟩
  have hn := Block.distinct hok
  have hs := List.nodup_reverse.2 hn
  simp only [Block.pts, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, List.nodup_cons, List.mem_cons,
    List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true] at hn hs
  refine chain_move H hw (by simpa using Move.four (C := C) u [] a b h1 h2 : Move C _ _).act.1 ?_ ?_ hok (fun c x y => ?_) (fun c x y => ?_) h
  · simp only [rts, LinearMap.comp_apply]; rw [q5, q3, q1]; simp only [map_add, map_smul, hr]; rfl
  · simp only [rts, LinearMap.comp_apply]; rw [q6, q4, q2]; simp only [map_add, map_smul, hr]; rfl
  · simp only [lab, LinearMap.comp_apply]; rw [q5, q6, q3, q4, q1, q2]
    simp only [map_add, map_smul, hr, Block.mv, hn, hs, if_true, if_false]
    exact .four x y a b h1 h2 (_, _, _, _)
  · simp only [lab, LinearMap.comp_apply]; rw [q5, q6, q3, q4, q1, q2]
    simp only [map_add, map_smul, hr, Block.mv, hn, hs, if_true, if_false]
    exact .four' x y a b h1 h2 (_, _, _, _)

theorem chain_long (H : PosDef C) {u v : List I} {a b : I} {L : List (Block I)} (h1 : C.A a b = -2) (h2 : C.A b a = -1)
    (hr : Weyl.act C (u ++ [a, b, a]) (Weyl.e b) = Weyl.e i) (hw : Red C (u ++ [a, b, a, b] ++ v))
    (h : Chain C i (u ++ [b, a, b, a] ++ v) L) : Chain C i (u ++ [a, b, a, b] ++ v) (.long (Weyl.act C u (Weyl.e a)) :: L) := by
  have q1 : Weyl.s C a (Weyl.e b) = (2 : ℤ) • Weyl.e a + Weyl.e b := by rw [s_two h1, add_comm]
  have q2 : Weyl.s C b (Weyl.e a) = Weyl.e a + Weyl.e b := s_one h2
  have q3 : Weyl.s C a (Weyl.s C b (Weyl.e a)) = Weyl.e a + Weyl.e b := by rw [q2, map_add, q1, s_e]; module
  have q4 : Weyl.s C b (Weyl.s C a (Weyl.e b)) = (2 : ℤ) • Weyl.e a + Weyl.e b := by rw [q1, map_add, map_smul, q2, s_e]; module
  have q5 : Weyl.s C a (Weyl.s C b (Weyl.s C a (Weyl.e b))) = Weyl.e b := by rw [q4, map_add, map_smul, q1, s_e]; module
  have q6 : Weyl.s C b (Weyl.s C a (Weyl.s C b (Weyl.e a))) = Weyl.e a := by rw [q3, map_add, q2, s_e]; module
  have hr : Weyl.act C u (Weyl.e b) = Weyl.e i := by rw [← hr, act_append]; exact congrArg _ q5.symm
  obtain ⟨f1, f2, f3, f4, f5⟩ := base_facts (a := a) hr
  have hok : (Block.long (Weyl.act C u (Weyl.e a))).Ok C i := ⟨f1, by rw [f2, h2], by rw [f3, f4]; rw [h1, h2] at f5; omega⟩
  have hn := Block.distinct hok
  have hs := List.nodup_reverse.2 hn
  simp only [Block.pts, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, List.nodup_cons, List.mem_cons,
    List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true] at hn hs
  refine chain_move H hw (by simpa using Move.four' (C := C) u [] b a h2 h1 : Move C _ _).act.1 ?_ ?_ hok (fun c x y => ?_) (fun c x y => ?_) h
  · simp only [rts, LinearMap.comp_apply]; rw [q5, q3, q1]; simp only [map_add, map_smul, hr]; rfl
  · simp only [rts, LinearMap.comp_apply]; rw [q6, q4, q2]; simp only [map_add, map_smul, hr]; rfl
  · simp only [lab, LinearMap.comp_apply]; rw [q5, q6, q3, q4, q1, q2]
    simp only [map_add, map_smul, hr, Block.mv, hn, hs, if_true, if_false]
    exact .four' x y b a h2 h1 (_, _, _, _)
  · simp only [lab, LinearMap.comp_apply]; rw [q5, q6, q3, q4, q1, q2]
    simp only [map_add, map_smul, hr, Block.mv, hn, hs, if_true, if_false]
    exact .four x y b a h2 h1 (_, _, _, _)

/-- The induction on the braid moves. -/
theorem chain (H : PosDef C) {w : List I} {L : List (Block I)} (h : Simply C i w L) (hw : Red C w) : Chain C i w L := by
  have key : ∀ {x y : List I}, Move C x y → Red C x → Red C y := fun h hx => hx.congr h.act.1.symm h.act.2.symm
  induction h with
  | front m => exact chain_front H hw
  | two u v a b L hab h _ ih => exact chain_two hab h (ih (key (.two u v a b hab h) hw))
  | simple u v a b L h h' hr _ ih => exact chain_simple H h h' hr hw (ih (key (.three u v a b h h') hw))
  | short u v a b L h h' hr _ ih => exact chain_short H h h' hr hw (ih (key (.four u v a b h h') hw))
  | long u v a b L h h' hr _ ih => exact chain_long H h h' hr hw (ih (key (.four' u v b a h' h) hw))

/-! ### Theorem 4.5 -/

section Main

variable {K : Type*} [CommRing K] [Nontrivial K] {q : Kˣ} {r : I → K} (H : PosDef C) (hL : Laced C) (G : Good C q r) {S : Subring K}
  (hS : AtZero S q) (k : ∀ i, KashiwaraOps C q i)
include H hS

/-- **Theorem 4.5.** Let `w` be a reduced word of the longest element in types `A` to `F` that is simply braided for `i`, and let `c` be labels of the positive
roots. In `B(∞)`, Kashiwara's operator `f̃_i` maps the class of the PBW monomial of `c` to the class of the PBW monomial that the bracketing rule gives,
and no other data on `w` have this class.
The source does not consider type `G₂` (its introduction, p. 2), so this is the theorem as it states it.
Cited result: arxiv-1606.01978v2#theorem:4.5 -/
theorem theorem_4_5 {w : List I} (hw : Long C w) {L : List (Block I)} (h : Simply C i w L) (c : (I → ℤ) → ℕ) :
    cls S q (fun i => (k i).f) 1 ((k i).f (PP hL G (labels C w c))) = cls S q (fun i => (k i).f) 1 (PP hL G (labels C w (rule C i L c))) ∧
      ∀ z : List (I × ℕ), z.map Prod.fst = w →
        cls S q (fun i => (k i).f) 1 (PP hL G z) = cls S q (fun i => (k i).f) 1 ((k i).f (PP hL G (labels C w c))) →
          z = labels C w (rule C i L c) := by
  have hf : ∀ x y : UqMinus C q, cls S q (fun i => (k i).f) 1 x = cls S q (fun i => (k i).f) 1 y →
      cls S q (fun i => (k i).f) 1 ((k i).f x) = cls S q (fun i => (k i).f) 1 ((k i).f y) := fun x y h => by
    rw [cls_eq_iff] at h ⊢
    refine h.map (k i).f fun u hu => map_span (k i).f ?_ u hu
    rintro _ ⟨v, rfl⟩
    exact subset_span ⟨i :: v, rfl⟩
  obtain ⟨n, t, h1, h2⟩ := (chain H h hw.1).2 c
  have w1 : Long C ((labels C w c).map Prod.fst) := by rw [lab_fst]; exact hw
  have w2 : Long C (i :: t.map Prod.fst) := w1.congr (moves_braid h1)
  have t1 := transition H (hL := hL) (G := G) hS k w1 h1
  have t2 := transition H (hL := hL) (G := G) hS k (x := (i, n + 1) :: t) w2 h2
  have e := (hf _ _ t1.1).symm
  rw [f_PP H hS k w2.1] at e
  refine ⟨e.trans t2.1.symm, fun z hz h => t2.2 z (by rw [hz, lab_fst]) (h.trans e)⟩

end Main

end Bracketing

end QuantumWeight.PBWCrystal
