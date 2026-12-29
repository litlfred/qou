import QOU.StandardModel.CubicalNeighbourhoods

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The time links of one layer (S6, `qou-f2xg`)

On the lattice `(ℤ × ℤ) × T` call the first direction time. `layer ε Λ Rx i` is the set of links in
the time direction that start at time `i`, belong to `Λ`, and are not on the far side of the
rectangle (position `Rx`, height `0`). The link `near i` is the one on the near side.

* A plaquette contains at most two links of a layer (`card_inter_layer_le`), and it does not meet two
  layers (`one_layer`).
* `twist z v` is the same number `v` on every link of the layer. A plaquette of `Λ` through a
  link at distance less than `Rx - 1` from the near side does not see it (`pair_twist_plaquette`).
  The rectangle sees it once (`pair_twist_loop`).

So with all other links fixed, a layer is a spin model on the space of one dimension less, each link
has one neighbour in each plaquette, and the Wilson loop is the correlation of the two sides.
-/

namespace QOU.StandardModel.CubicalTimeLayers

open Finset
open PeelingAreaBound hiding star
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform

variable {T D : Type*} [AddCommGroup T] [DecidableEq T] [Fintype D] [LinearOrder D]

/-- A time link at time `i` that is not on the far side of the rectangle. -/
def InLayer (Rx i : ℕ) : Edge T D → Prop
  | .pe x t false => x.1 = i ∧ ¬ (x.2 = Rx ∧ t = 0)
  | .pe _ _ true => False
  | .te .. => False

instance (Rx i : ℕ) : DecidablePred (InLayer (T := T) (D := D) Rx i) := fun e =>
  match e with
  | .pe _ _ false => inferInstanceAs (Decidable (_ ∧ _))
  | .pe _ _ true => inferInstanceAs (Decidable False)
  | .te .. => inferInstanceAs (Decidable False)

/-- The link of the near side at time `i`. -/
def near (T D : Type*) [AddCommGroup T] (i : ℕ) : Edge T D := .pe ((i : ℤ), 0) 0 false

/-- The time links of `Λ` at time `i`, without the far side, and with the near one. -/
def layer (ε : D → T) (Λ : Finset (Cell T D)) (Rx i : ℕ) : Finset (Edge T D) :=
  (insert (near T D i) (Λ.biUnion (links ε))).filter (InLayer Rx i)

/-- The distance from the near side along the second direction. -/
def dist : Edge T D → ℕ
  | .pe x _ _ => x.2.natAbs
  | .te .. => 0

theorem inLayer_of_mem {ε : D → T} {Λ : Finset (Cell T D)} {Rx i : ℕ} {e : Edge T D}
    (h : e ∈ layer ε Λ Rx i) : InLayer Rx i e := (mem_filter.1 h).2

theorem mem_layer {ε : D → T} {Λ : Finset (Cell T D)} {Rx i : ℕ} {e : Edge T D} {q : Cell T D}
    (hq : q ∈ Λ) (he : e ∈ links ε q) (h : InLayer Rx i e) : e ∈ layer ε Λ Rx i :=
  mem_filter.2 ⟨mem_insert_of_mem (mem_biUnion.2 ⟨q, hq, he⟩), h⟩

theorem near_mem {ε : D → T} {Λ : Finset (Cell T D)} {Rx i : ℕ} (hR : 1 ≤ Rx) :
    near T D i ∈ layer ε Λ Rx i :=
  mem_filter.2 ⟨mem_insert_self _ _, rfl, fun h => by
    have : (0 : ℤ) = Rx := h.1
    omega⟩

/-- The time links of a plaquette: none, or two at the same time, at distance at most one. -/
theorem time_links (ε : D → T) (q : Cell T D) :
    (∀ e ∈ links ε q, ∀ Rx i, ¬ InLayer Rx i e) ∨
    ∃ (x y : ℤ × ℤ) (s t : T), y.1 = x.1 ∧ (y.2 = x.2 ∨ y.2 = x.2 + 1) ∧
      (.pe x s false ∈ links ε q ∧ .pe y t false ∈ links ε q) ∧
      (∀ e ∈ links ε q, ∀ Rx i, InLayer Rx i e → e = .pe x s false ∨ e = .pe y t false) ∧
      ∀ (p : ℕ) [Fact p.Prime] (c : Edge T D → ZMod p), (∀ e, (∀ x t, e ≠ .pe x t false) → c e = 0) →
        pair c (bd ε q.1) = c (.pe x s false) - c (.pe y t false) := by
  have hs (p : ℕ) [Fact p.Prime] (c : Edge T D → ZMod p) (e : Edge T D) :
      AddMonoidHom.mk' (pair c) (pair_add_right c) (Finsupp.single e 1) = c e :=
    (pair_single _ _ _).trans (one_mul _)
  obtain ⟨q, hq⟩ := q
  cases q with
  | par x t =>
    refine Or.inr ⟨x, x + u true, t, t, by simp [u], Or.inr (by simp [u]), ?_, ?_, ?_⟩
    · simp [links, letters, pword]
    · intro e he Rx i hi
      simp only [links, letters, pword, List.map_cons, List.map_nil, List.mem_toFinset,
        List.mem_cons, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl | rfl <;> simp_all [InLayer]
    · intro p _ c hc
      change AddMonoidHom.mk' (pair c) (pair_add_right c) _ = _
      simp only [bd, map_add, map_sub, hs]
      rw [hc (.pe (x + u false) t true) (by simp), hc (.pe x t true) (by simp)]; ring
  | mix x t a k =>
    cases a with
    | true =>
      refine Or.inl fun e he Rx i hi => ?_
      simp only [links, letters, pword, List.map_cons, List.map_nil, List.mem_toFinset,
        List.mem_cons, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl | rfl <;> simp_all [InLayer]
    | false =>
      refine Or.inr ⟨x, x, t, t + ε k, rfl, Or.inl rfl, ?_, ?_, ?_⟩
      · simp [links, letters, pword]
      · intro e he Rx i hi
        simp only [links, letters, pword, List.map_cons, List.map_nil, List.mem_toFinset,
          List.mem_cons, List.not_mem_nil, or_false] at he
        rcases he with rfl | rfl | rfl | rfl <;> simp_all [InLayer]
      · intro p _ c hc
        change AddMonoidHom.mk' (pair c) (pair_add_right c) _ = _
        simp only [bd, map_add, map_sub, hs]
        rw [hc (.te (x + u false) t k) (by simp), hc (.te x t k) (by simp)]; ring
  | trans x t k l =>
    refine Or.inl fun e he Rx i hi => ?_
    simp only [links, letters, pword, List.map_cons, List.map_nil, List.mem_toFinset,
      List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl | rfl | rfl <;> simp_all [InLayer]

/-- **A plaquette contains at most two links of a layer.** -/
theorem card_inter_layer_le (ε : D → T) (Λ : Finset (Cell T D)) (Rx i : ℕ) (q : Cell T D) :
    (links ε q ∩ layer ε Λ Rx i).card ≤ 2 := by
  rcases time_links ε q with h | ⟨x, y, s, t, -, -, -, h, -⟩
  · rw [card_eq_zero.2 (eq_empty_of_forall_notMem fun e he =>
      h e (mem_inter.1 he).1 Rx i (inLayer_of_mem (mem_inter.1 he).2))]
    exact Nat.zero_le _
  · refine (card_le_card (t := {.pe x s false, .pe y t false}) fun e he => ?_).trans card_le_two
    have := h e (mem_inter.1 he).1 Rx i (inLayer_of_mem (mem_inter.1 he).2)
    simpa using this

/-- Neighbours in a layer are at distance at most one from each other. -/
theorem dist_le_succ (ε : D → T) (Λ : Finset (Cell T D)) (Rx i : ℕ) (q : Cell T D) {k l : Edge T D}
    (hk : k ∈ links ε q) (hl : l ∈ links ε q) (hk' : k ∈ layer ε Λ Rx i)
    (hl' : l ∈ layer ε Λ Rx i) : dist k ≤ dist l + 1 := by
  rcases time_links ε q with h | ⟨x, y, s, t, -, hy, -, h, -⟩
  · exact (h k hk Rx i (inLayer_of_mem hk')).elim
  · rcases h k hk Rx i (inLayer_of_mem hk') with rfl | rfl <;>
      rcases h l hl Rx i (inLayer_of_mem hl') with rfl | rfl <;> simp only [dist] <;> omega

theorem time_eq {Rx i : ℕ} {x : ℤ × ℤ} {t : T} (h : InLayer Rx i (.pe x t false : Edge T D)) :
    x.1 = i := h.1

/-- Different layers have no common link. -/
theorem disjoint_layer (ε : D → T) (Λ : Finset (Cell T D)) (Rx : ℕ) {i j : ℕ} (hij : i ≠ j) :
    Disjoint (layer ε Λ Rx i) (layer ε Λ Rx j) := by
  refine disjoint_left.2 fun e h1 h2 => ?_
  have h1 := inLayer_of_mem h1
  have h2 := inLayer_of_mem h2
  match e, h1, h2 with
  | .pe x t false, h1, h2 =>
    have := time_eq h1
    have := time_eq h2
    omega

/-- **A plaquette does not meet two layers.** -/
theorem one_layer (ε : D → T) (Λ : Finset (Cell T D)) (Rx : ℕ) (q : Cell T D) {i j : ℕ}
    (hij : i ≠ j) :
    Disjoint (links ε q) (layer ε Λ Rx i) ∨ Disjoint (links ε q) (layer ε Λ Rx j) := by
  by_contra hn
  rw [not_or, not_disjoint_iff, not_disjoint_iff] at hn
  obtain ⟨⟨k, hk, hk'⟩, l, hl, hl'⟩ := hn
  have a := inLayer_of_mem hk'
  have b := inLayer_of_mem hl'
  rcases time_links ε q with h | ⟨x, y, s, t, hy, -, -, h, -⟩
  · exact h k hk Rx i a
  · rcases h k hk Rx i a with rfl | rfl <;> rcases h l hl Rx j b with rfl | rfl <;>
      · have := time_eq a
        have := time_eq b
        omega

/-- The number `v` on every link of the layer. -/
def twist (ε : D → T) (Λ : Finset (Cell T D)) (Rx i : ℕ) {p : ℕ} (v : ZMod p) (e : Edge T D) :
    ZMod p := if e ∈ layer ε Λ Rx i then v else 0

theorem twist_eq_zero (ε : D → T) (Λ : Finset (Cell T D)) (Rx i : ℕ) {p : ℕ} (v : ZMod p)
    (e : Edge T D) (h : ¬ InLayer Rx i e) : twist ε Λ Rx i v e = 0 :=
  if_neg fun h' => h (inLayer_of_mem h')

/-- **A plaquette close to the near side does not see the twist.** -/
theorem pair_twist_plaquette (ε : D → T) {Λ : Finset (Cell T D)} {Rx i : ℕ} {p : ℕ} [Fact p.Prime]
    (v : ZMod p) {q : Cell T D} (hq : q ∈ Λ) {l : Edge T D} (hl : l ∈ links ε q)
    (hl' : l ∈ layer ε Λ Rx i) (hd : dist l < Rx - 1) :
    pair (twist ε Λ Rx i v) (bd ε q.1) = 0 := by
  have a := inLayer_of_mem hl'
  rcases time_links ε q with h | ⟨x, y, s, t, hy, hy2, hm, h, hc⟩
  · exact (h l hl Rx i a).elim
  · rw [hc p _ fun e he => twist_eq_zero ε Λ Rx i v e fun h' => by
      match e, h' with
      | .pe x t false, _ => exact he x t rfl]
    have key : x.1 = i ∧ x.2.natAbs < Rx ∧ y.2.natAbs < Rx := by
      rcases h l hl Rx i a with rfl | rfl <;>
        · have := time_eq a
          simp only [dist] at hd
          omega
    have h1 : (.pe x s false : Edge T D) ∈ layer ε Λ Rx i :=
      mem_layer hq hm.1 ⟨key.1, fun h => by have := h.1; omega⟩
    have h2 : (.pe y t false : Edge T D) ∈ layer ε Λ Rx i :=
      mem_layer hq hm.2 ⟨hy.trans key.1, fun h => by have := h.1; omega⟩
    rw [twist, twist, if_pos h1, if_pos h2, sub_self]

/-- **The rectangle sees the twist of a layer once.** -/
theorem pair_twist_loop (ε : D → T) (Λ : Finset (Cell T D)) {Rt Rx i : ℕ} (hi : i < Rt)
    (hR : 1 ≤ Rx) {p : ℕ} [Fact p.Prime] (v : ZMod p) :
    pair (twist ε Λ Rx i v) (wch p (rword T D Rt Rx)) = v := by
  set c := twist ε Λ Rx i v
  have hs (e : Edge T D) : AddMonoidHom.mk' (pair c) (pair_add_right c) (Finsupp.single e 1) = c e :=
    (pair_single _ _ _).trans (one_mul _)
  change AddMonoidHom.mk' (pair c) (pair_add_right c) _ = _
  have e1 : ∀ x : ℤ × ℤ, c (.pe x 0 true) = 0 := fun x => twist_eq_zero ε Λ Rx i v _ id
  have e2 : ∀ j : ℕ, c (.pe ((0, (Rx : ℤ)) + j • u false) 0 false) = 0 := fun j =>
    twist_eq_zero ε Λ Rx i v _ fun h => h.2 ⟨by simp [u], rfl⟩
  have e3 : ∀ j : ℕ, c (.pe ((0 : ℤ × ℤ) + j • u false) 0 false) = if j = i then v else 0 := by
    intro j
    split_ifs with h
    · subst h
      have : (.pe ((0 : ℤ × ℤ) + j • u false) 0 false : Edge T D) = near T D j := by simp [near, u]
      rw [this]; exact if_pos (near_mem hR)
    · refine twist_eq_zero ε Λ Rx i v _ fun h' => h ?_
      have := time_eq h'
      simp [u] at this; exact this
  simp only [rword, wch_append, wch_reverse, wch_side, map_add, map_sum, if_true, Bool.false_eq_true,
    if_false, one_smul, neg_smul, map_neg, hs, e1, e2, e3]
  simp [hi]

/-- In a layer the rectangle contains only the near link. -/
theorem rword_layer (ε : D → T) (Λ : Finset (Cell T D)) (Rt Rx i : ℕ) {e : Edge T D}
    (he : e ∈ letters (rword T D Rt Rx)) : e ∉ layer ε Λ Rx i ∨ e = near T D i := by
  have hside : ∀ (x : ℤ × ℤ) (a b : Bool) (n : ℕ), ∀ s ∈ side T D x a b n,
      ∃ j : ℕ, s.1 = .pe (x + j • u a) 0 a := by
    intro x a b n
    induction n with
    | zero => simp [side]
    | succ n ih =>
      intro s hs
      rw [side, List.mem_append, List.mem_singleton] at hs
      rcases hs with hs | rfl
      exacts [ih s hs, ⟨n, rfl⟩]
  obtain ⟨s, hs, rfl⟩ := List.mem_map.1 (List.mem_toFinset.1 he)
  refine or_iff_not_imp_left.2 fun h => ?_
  have h' := inLayer_of_mem (not_not.1 h)
  simp only [rword, List.mem_append, List.mem_reverse] at hs
  rcases hs with ((hs | hs) | hs) | hs <;> obtain ⟨j, hj⟩ := hside _ _ _ _ s hs <;> rw [hj] at h' ⊢
  · have := time_eq h'
    have : j = i := by simpa [u] using this
    subst this; simp [near, u]
  · exact h'.elim
  · exact (h'.2 ⟨by simp [u], rfl⟩).elim
  · exact h'.elim

end QOU.StandardModel.CubicalTimeLayers
