/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Smooth
import BraidKnotOctonion.Topology.PL.LinkDiagram.Descending
import HeckeTemperleyLieb.DiagramDegreeBounds

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The descending states of one component all have the same writhe

Let `v₀` be a vertex of a shadow away from the crossings, and let `A` be a set of crossings such that the state `A` has one component.
Walk along it from `v₀` (`Walk`), and let each crossing in `A` be passed first on the upper strand. The total sign of the crossings is then
a number that depends on the shadow and on `v₀` only, not on `A` (`Shadow.writhe_walk`). The proof is Whitney's formula, together with the
invariance of the rotation number under smoothing.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram QOU.SchurWeyl.HomflyDegree

/-- **A walk** along a permutation with one cycle: `q 0, …, q (n - 1)` are all elements, each once, and `q n = q 0`. -/
structure Walk {V : Type*} (P : Perm V) (n : ℕ) (q : ℕ → V) : Prop where
  step : ∀ j, P (q j) = q (j + 1)
  close : q n = q 0
  inj : ∀ i < n, ∀ j < n, q i = q j → i = j
  surj : ∀ v, ∃ j < n, q j = v

namespace Walk

variable {V : Type*} {P : Perm V} {n : ℕ} {q : ℕ → V}

lemma sum_eq [Fintype V] [DecidableEq V] {M : Type*} [AddCommMonoid M] (h : Walk P n q) (f : V → M) :
    ∑ v, f v = ∑ j ∈ Finset.range n, f (q j) := by
  symm
  refine Finset.sum_bij (fun j _ => q j) (fun _ _ => Finset.mem_univ _) (fun i hi j hj e => ?_) (fun v _ => ?_)
    fun _ _ => rfl
  · exact h.inj i (Finset.mem_range.1 hi) j (Finset.mem_range.1 hj) e
  · obtain ⟨j, hj, rfl⟩ := h.surj v; exact ⟨j, Finset.mem_range.2 hj, rfl⟩

lemma eq_of_step (h : Walk P n q) {i j : ℕ} (hi : i < n) (hj : j < n) (e : P (q i) = q j) :
    j = i + 1 ∨ (i + 1 = n ∧ j = 0) := by
  rw [h.step] at e
  rcases Nat.lt_or_ge (i + 1) n with h1 | h1
  · exact Or.inl (h.inj _ h1 _ hj e).symm
  · have h2 : i + 1 = n := by omega
    rw [h2, h.close] at e
    exact Or.inr ⟨h2, (h.inj _ (by omega) _ hj e).symm⟩

end Walk

/-- The sum over the ordered pairs of a walk of a function with two nonzero places. -/
lemma sum_pair_places {V : Type*} [DecidableEq V] {P : Perm V} {n : ℕ} {q : ℕ → V} (h : Walk P n q) {i₀ j₀ : ℕ}
    (hi : i₀ < n) (hj : j₀ < n) (hne : i₀ ≠ j₀) :
    ∑ j ∈ Finset.range n, ∑ i ∈ Finset.range j, (if q i = q i₀ ∧ q j = q j₀ then (-1 : ℤ) else
      if q i = q j₀ ∧ q j = q i₀ then 1 else 0) = if i₀ < j₀ then -1 else 1 := by
  have key : ∀ j < n, ∀ i < j, (if q i = q i₀ ∧ q j = q j₀ then (-1 : ℤ) else if q i = q j₀ ∧ q j = q i₀ then 1 else 0) =
      if i = i₀ ∧ j = j₀ then -1 else if i = j₀ ∧ j = i₀ then 1 else 0 := by
    intro j hj' i hi'
    have e : ∀ a < n, ∀ b < n, (q a = q b ↔ a = b) := fun a ha b hb => ⟨h.inj a ha b hb, fun e => by rw [e]⟩
    simp only [e i (by omega) _ hi, e i (by omega) _ hj, e j hj' _ hi, e j hj' _ hj]
  rw [Finset.sum_congr rfl fun j hj' => Finset.sum_congr rfl fun i hi' =>
    key j (Finset.mem_range.1 hj') i (Finset.mem_range.1 hi')]
  rcases Nat.lt_or_gt_of_ne hne with hl | hl
  · rw [if_pos hl, Finset.sum_eq_single j₀, Finset.sum_eq_single i₀, if_pos ⟨rfl, rfl⟩]
    · intro i _ hi'; rw [if_neg fun e => hi' e.1, if_neg fun e => hne e.2.symm]
    · intro hc; exact absurd (Finset.mem_range.2 hl) hc
    · intro j _ hj'
      refine Finset.sum_eq_zero fun i hi' => ?_
      have := Finset.mem_range.1 hi'
      rw [if_neg fun e => hj' e.2, if_neg fun e => by omega]
    · intro hc; exact absurd (Finset.mem_range.2 hj) hc
  · rw [if_neg (by omega), Finset.sum_eq_single i₀, Finset.sum_eq_single j₀, if_neg fun e => hne e.2, if_pos ⟨rfl, rfl⟩]
    · intro i _ hi'; rw [if_neg fun e => hne e.2, if_neg fun e => hi' e.1]
    · intro hc; exact absurd (Finset.mem_range.2 hl) hc
    · intro j _ hj'
      refine Finset.sum_eq_zero fun i hi' => ?_
      have := Finset.mem_range.1 hi'
      rw [if_neg fun e => by omega, if_neg fun e => hj' e.2]
    · intro hc; exact absurd (Finset.mem_range.2 hi) hc

namespace Shadow

variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] {D : Shadow V X}
  {A : Finset X}

lemma cr_ab_cd (x : X) : cr (D.r (D.a x)) (D.r (D.σ (D.a x))) (D.r (D.c x)) (D.r (D.σ (D.c x))) = -1 :=
  cr_of_cross (D.cross x).hb (D.cross x).ha (D.cross x).hd (D.cross x).hc

lemma cr_cd_ab (x : X) : cr (D.r (D.c x)) (D.r (D.σ (D.c x))) (D.r (D.a x)) (D.r (D.σ (D.a x))) = 1 := by
  have hc := D.cross x
  rw [cr_swap₁ (D.r (D.σ (D.c x))), cr_of_cross hc.hc hc.hd, neg_neg]
  · rw [side_swap (D.r (D.c x))]; linarith [hc.hb]
  · rw [side_swap (D.r (D.c x))]; linarith [hc.ha]

/-- The crossing of two edges of a state. -/
lemma cr_edges {u w : V} (huw : u ≠ w) (h1 : w ≠ D.next A u) (h2 : u ≠ D.next A w) :
    cr (D.r u) (D.r (D.next A u)) (D.r w) (D.r (D.next A w)) =
      ∑ x ∈ A, if u = D.a x ∧ w = D.c x then -1 else if u = D.c x ∧ w = D.a x then 1 else 0 := by
  by_cases h : ∃ x ∈ A, (u = D.a x ∧ w = D.c x) ∨ (u = D.c x ∧ w = D.a x)
  · obtain ⟨x, hx, h⟩ := h
    rw [Finset.sum_eq_single x]
    · rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rw [if_pos ⟨rfl, rfl⟩, next_a hx, next_c hx, cr_ab_cd]
      · rw [if_neg fun e => D.ac_ne x e.1.symm, if_pos ⟨rfl, rfl⟩, next_a hx, next_c hx, cr_cd_ab]
    · intro y _ hy
      rw [if_neg, if_neg]
      · rintro ⟨e1, e2⟩
        rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        exacts [D.ac_ne' x y e1, hy (D.c_injective e1).symm]
      · rintro ⟨e1, e2⟩
        rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        exacts [hy (D.a_injective e1).symm, D.ac_ne' y x e1.symm]
    · exact fun h => absurd hx h
  · push_neg at h
    rw [Finset.sum_eq_zero fun x hx => by rw [if_neg fun e => (h x hx).1 e.1 e.2, if_neg fun e => (h x hx).2 e.1 e.2]]
    refine cr_eq_zero fun z hz hz' => ?_
    rcases meet_next (A := A) huw (fun x hx => ⟨fun e => (h x hx).1 e.1 e.2, fun e => (h x hx).2 e.1 e.2⟩) hz hz' with
      ⟨e, -⟩ | ⟨e, -⟩
    exacts [h1 e, h2 e]

lemma next_of_not_hull {v : V} (h : ∀ x, D.r v ∉ D.hull x) : D.next A v = D.σ v :=
  next_other fun x => ⟨fun e => h x (e ▸ D.a_mem x), fun e => h x (e ▸ D.c_mem x)⟩

lemma next_eq_of_not_hull {v w : V} (h : ∀ x, D.r v ∉ D.hull x) (e : D.next A w = v) : w = D.σ.symm v := by
  rcases D.next_cases A w with ⟨e', -⟩ | ⟨y, -, ⟨-, e'⟩ | ⟨-, e'⟩⟩
  · rw [eq_symm_apply, ← e', e]
  · exact absurd (D.d_mem y) (by rw [← e', e]; exact h y)
  · exact absurd (D.b_mem y) (by rw [← e', e]; exact h y)

variable (D) in
/-- The writhe of the descending states of one component. -/
noncomputable def descWrithe (v₀ : V) : ℤ :=
  cr (D.r v₀) (D.r (D.σ v₀)) (D.r (D.σ.symm v₀)) (D.r v₀) - cr (D.r (D.σ.symm v₀)) (D.r v₀) (D.r v₀) (D.r (D.σ v₀)) -
    D.turn v₀ (D.next ∅)

/-- **The descending states of one component have the same writhe.** -/
theorem writhe_walk {n : ℕ} {q : ℕ → V} (hq : Walk (D.next A) n q) (h₀ : ∀ x, D.r (q 0) ∉ D.hull x) {ε : X → Bool}
    (hε : ∀ x ∈ A, ∀ i < n, ∀ j < n, q i = D.a x → q j = D.c x → (ε x = true ↔ i < j)) :
    stateWrithe A ε = D.descWrithe (q 0) := by
  have hn : 3 ≤ n := by
    obtain ⟨j, hj, -⟩ := hq.surj (q 0)
    have s0 := hq.step 0
    have s1 := hq.step 1
    by_contra hc
    have : n = 1 ∨ n = 2 := by omega
    rcases this with rfl | rfl
    · have := edge_ne (D := D) (A := A) (q 0)
      rw [s0, zero_add, hq.close] at this; exact this rfl
    · refine next_next_ne (D := D) (A := A) (q 0) ?_
      rw [s0, zero_add, s1]; exact hq.close
  have W := sum_cr_path (fun j => D.r (q j)) n (by simp only [hq.close]) (by
    simp only [← hq.step, hq.close])
  simp only at W
  -- the right side
  have R : ∑ j ∈ Finset.range n, (up (D.r (q j)) (D.r (q (j + 1))) (D.r (q 0)) - dn (D.r (q j)) (D.r (q (j + 1))) (D.r (q 0))) +
      ∑ j ∈ Finset.range n, (dn (D.r (q j)) (D.r (q (j + 1))) (D.r (q (j + 2))) -
        up (D.r (q (j + 1))) (D.r (q (j + 2))) (D.r (q j))) = D.turn (q 0) (D.next A) := by
    unfold turn
    rw [hq.sum_eq, hq.sum_eq]
    simp only [hq.step]
  rw [R, turn_eq h₀] at W
  -- the pairs
  have T : ∀ j ∈ Finset.range n, ∀ i ∈ Finset.range j, cr (D.r (q i)) (D.r (q (i + 1))) (D.r (q j)) (D.r (q (j + 1))) =
      (if j = i + 1 then cr (D.r (q i)) (D.r (q (i + 1))) (D.r (q (i + 1))) (D.r (q (i + 2))) else 0) +
      (if i = 0 ∧ j + 1 = n then cr (D.r (q 0)) (D.r (q 1)) (D.r (q (n - 1))) (D.r (q 0)) else 0) +
      ∑ x ∈ A, if q i = D.a x ∧ q j = D.c x then -1 else if q i = D.c x ∧ q j = D.a x then 1 else 0 := by
    intro j hj i hi
    have hj := Finset.mem_range.1 hj
    have hi := Finset.mem_range.1 hi
    have hz : D.next A (q i) = q j ∨ D.next A (q j) = q i → ∑ x ∈ A, (if q i = D.a x ∧ q j = D.c x then (-1 : ℤ) else
        if q i = D.c x ∧ q j = D.a x then 1 else 0) = 0 := by
      intro h
      refine Finset.sum_eq_zero fun x hx => ?_
      rw [if_neg, if_neg]
      · rintro ⟨e1, e2⟩
        rw [e1, e2, next_a hx, next_c hx] at h
        exact h.elim (fun e => a_ne_d _ _ e.symm) fun e => c_ne_b _ _ e.symm
      · rintro ⟨e1, e2⟩
        rw [e1, e2, next_a hx, next_c hx] at h
        exact h.elim (fun e => c_ne_b _ _ e.symm) fun e => a_ne_d _ _ e.symm
    by_cases c1 : j = i + 1
    · rw [if_pos c1, if_neg fun e => by omega, hz (Or.inl (by rw [hq.step, c1])), c1]; ring
    by_cases c2 : i = 0 ∧ j + 1 = n
    · rw [if_neg c1, if_pos c2, hz (Or.inr (by rw [hq.step, c2.2, hq.close, c2.1])), c2.1, c2.2, hq.close,
        show n - 1 = j by omega]; ring
    · rw [if_neg c1, if_neg c2, ← hq.step i, ← hq.step j, cr_edges, zero_add, zero_add]
      · intro e; have := hq.inj _ (by omega) _ hj e; omega
      · intro e; rcases hq.eq_of_step (by omega) hj e.symm with h | h <;> omega
      · intro e; rcases hq.eq_of_step hj (by omega) e.symm with h | h <;> omega
  rw [Finset.sum_congr rfl fun j hj => Finset.sum_congr rfl fun i hi => T j hj i hi] at W
  simp only [Finset.sum_add_distrib] at W
  -- the neighbours
  have S1 : ∑ j ∈ Finset.range n, ∑ i ∈ Finset.range j,
      (if j = i + 1 then cr (D.r (q i)) (D.r (q (i + 1))) (D.r (q (i + 1))) (D.r (q (i + 2))) else 0) =
      ∑ i ∈ Finset.range (n - 1), cr (D.r (q i)) (D.r (q (i + 1))) (D.r (q (i + 1))) (D.r (q (i + 2))) := by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [Finset.sum_range_succ', Finset.range_zero, Finset.sum_empty, add_zero, Nat.add_sub_cancel]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_eq_single j, if_pos rfl]
    · intro i _ hi; rw [if_neg fun e => hi (by omega)]
    · intro h; exact absurd (Finset.self_mem_range_succ j) h
  have S1' : ∑ j ∈ Finset.range n, cr (D.r (q j)) (D.r (q (j + 1))) (D.r (q (j + 1))) (D.r (q (j + 2))) =
      ∑ i ∈ Finset.range (n - 1), cr (D.r (q i)) (D.r (q (i + 1))) (D.r (q (i + 1))) (D.r (q (i + 2))) +
        cr (D.r (q (n - 1))) (D.r (q 0)) (D.r (q 0)) (D.r (q 1)) := by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [Finset.sum_range_succ, Nat.add_sub_cancel, hq.close, ← hq.step (m + 1), hq.close, hq.step 0]
  have S2 : ∑ j ∈ Finset.range n, ∑ i ∈ Finset.range j,
      (if i = 0 ∧ j + 1 = n then cr (D.r (q 0)) (D.r (q 1)) (D.r (q (n - 1))) (D.r (q 0)) else 0) =
      cr (D.r (q 0)) (D.r (q 1)) (D.r (q (n - 1))) (D.r (q 0)) := by
    rw [Finset.sum_eq_single (n - 1), Finset.sum_eq_single 0, if_pos ⟨rfl, by omega⟩]
    · intro i _ hi; rw [if_neg fun e => hi e.1]
    · intro h; exact absurd (Finset.mem_range.2 (by omega)) h
    · intro j _ hj; exact Finset.sum_eq_zero fun i _ => by rw [if_neg fun e => hj (by omega)]
    · intro h; exact absurd (Finset.mem_range.2 (by omega)) h
  have S3 : ∑ j ∈ Finset.range n, ∑ i ∈ Finset.range j, ∑ x ∈ A, (if q i = D.a x ∧ q j = D.c x then (-1 : ℤ) else
      if q i = D.c x ∧ q j = D.a x then 1 else 0) = -stateWrithe A ε := by
    rw [Finset.sum_congr rfl fun j _ => Finset.sum_comm, Finset.sum_comm, stateWrithe, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun x hx => ?_
    obtain ⟨i₀, hi, ei⟩ := hq.surj (D.a x)
    obtain ⟨j₀, hj, ej⟩ := hq.surj (D.c x)
    have hne : i₀ ≠ j₀ := by rintro rfl; exact D.ac_ne x (ei.symm.trans ej)
    rw [← ei, ← ej, sum_pair_places hq hi hj hne]
    have := hε x hx i₀ hi j₀ hj ei ej
    by_cases h : i₀ < j₀
    · rw [if_pos h, if_pos (this.2 h)]
    · rw [if_neg h, if_neg fun e => h (this.1 e), neg_neg]
  rw [S1, S1', S2, S3] at W
  have e1 : q 1 = D.σ (q 0) := by rw [← next_of_not_hull (A := A) h₀, hq.step]
  have e2 : q (n - 1) = D.σ.symm (q 0) := next_eq_of_not_hull (A := A) h₀ (by
    rw [hq.step, show n - 1 + 1 = n by omega, hq.close])
  rw [e1, e2] at W
  unfold descWrithe
  linarith

end Shadow

end QOU.MathlibExt.PL
