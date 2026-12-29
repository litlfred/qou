import BraidKnotOctonion.WhiteheadChainDiagram

/-!
# The components of a closed chain, and its self-writhe

`Next D e e'` says that edge `e` of a diagram continues as edge `e'`, through a crossing or a join. The
components are the classes of the equivalence relation it generates. `IsCompLabel D c` says that the
labelling `c` of the edges names the components, and `selfWrithe D c` is the sum of the signs of the
crossings of a component with itself. It does not depend on the labelling (`selfWrithe_eq`). The
coloured Jones polynomial of a link takes every component with framing zero, so its state sum is
corrected by the self-writhe.

For the closed chain `chainCode w` with at least one clasp:

* `isCompLabel_chain`: each belt is one component, and the two strands form one component for each clasp:
  it starts at one clasp and ends at the next;
* `selfWrithe_chainCode`: the crossings of a full twist always count. Those of a clasp count exactly when
  there is one clasp only. This is van der Veen's remark on the framing factor of the clasp.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, proof of Lemma 1
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.WhiteheadChain

open Finset PLDiagram
open QOU.Mass.QuantumSl2.TwistKnot (countP_bind_univ)

/-! ### Components -/

section General

variable {E : Type*}

/-- Edge `e` continues as edge `e'`. -/
inductive Next (D : Code E) : E → E → Prop
  | under {c : Crossing E} (h : c ∈ D.xs) : Next D c.uin c.uout
  | over {c : Crossing E} (h : c ∈ D.xs) : Next D c.oin c.oout
  | join {j : E × E × ℤ} (h : j ∈ D.js) : Next D j.1 j.2.1

/-- Two edges lie on the same component. -/
def SameComp (D : Code E) : E → E → Prop := Relation.EqvGen (Next D)

/-- `c` names the components of `D`: two edges have the same name exactly when they lie on the same
component. -/
def IsCompLabel {C : Type*} (D : Code E) (c : E → C) : Prop := ∀ e e', c e = c e' ↔ SameComp D e e'

/-- The sum of the signs of the crossings of a component with itself. -/
def selfWrithe {C : Type*} [DecidableEq C] (D : Code E) (c : E → C) : ℤ :=
  (D.xs.map fun x => if c x.uin = c x.oin then (if x.pos then (1 : ℤ) else -1) else 0).sum

/-- The self-writhe does not depend on the names of the components. -/
theorem selfWrithe_eq {C C' : Type*} [DecidableEq C] [DecidableEq C'] {D : Code E} {c : E → C} {c' : E → C'}
    (h : IsCompLabel D c) (h' : IsCompLabel D c') : selfWrithe D c = selfWrithe D c' := by
  unfold selfWrithe
  congr 1
  exact Multiset.map_congr rfl fun x _ => if_congr ((h _ _).trans (h' _ _).symm) rfl rfl

end General

variable {k : ℕ}

/-- The tangle is a clasp. -/
def Tangle.isClasp : Tangle → Bool
  | .clasp _ => true
  | _ => false

/-- The number of clasps before level `i`. -/
def cnt (w : Fin k → Tangle) (i : ℕ) : ℕ := #{j : Fin k | (j : ℕ) < i ∧ (w j).isClasp}

theorem cnt_zero (w : Fin k → Tangle) : cnt w 0 = 0 := by simp [cnt]

theorem cnt_succ (w : Fin k → Tangle) (i : Fin k) :
    cnt w (i + 1) = cnt w i + if (w i).isClasp then 1 else 0 := by
  unfold cnt
  have h : ({j : Fin k | (j : ℕ) < i + 1 ∧ (w j).isClasp} : Finset (Fin k))
      = ({j : Fin k | (j : ℕ) < i ∧ (w j).isClasp} : Finset (Fin k)) ∪ (if (w i).isClasp then {i} else ∅) := by
    ext j
    split_ifs with hc
    · simp only [mem_filter, mem_univ, true_and, mem_union, mem_singleton]
      constructor
      · rintro ⟨h1, h2⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 h1 with h3 | h3
        · exact Or.inl ⟨h3, h2⟩
        · exact Or.inr (Fin.ext h3)
      · rintro (⟨h1, h2⟩ | rfl)
        · exact ⟨by omega, h2⟩
        · exact ⟨by omega, hc⟩
    · simp only [mem_filter, mem_univ, true_and, union_empty]
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨?_, h2⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 h1 with h3 | h3
        · exact h3
        · exact absurd (Fin.ext h3 ▸ h2) hc
      · rintro ⟨h1, h2⟩
        exact ⟨by omega, h2⟩
  rw [h, card_union_of_disjoint]
  · split_ifs <;> simp
  · split_ifs
    · simp
    · simp

theorem cnt_mono (w : Fin k → Tangle) {i j : ℕ} (h : i ≤ j) : cnt w i ≤ cnt w j :=
  card_le_card fun x hx => by
    simp only [mem_filter, mem_univ, true_and] at hx ⊢
    exact ⟨by omega, hx.2⟩

/-- The names of the edges inside a tangle: `l` before and `l'` after a clasp, `z` for a belt. -/
def innerLab {C : Type*} (l l' z : C) : (τ : Tangle) → Fin τ.size → C
  | .twist _ => fun _ => l
  | .belt => ![l, l, z, z, z, z, z, z, z]
  | .clasp _ => ![l', l, l, l, l']

/-- The names of the components of a closed chain: the strands by the number of clasps before the level,
modulo the number of clasps; the belts by their place. -/
def lab (w : Fin k → Tangle) : Edge w → ℕ ⊕ Fin k
  | Sum.inl q => Sum.inl (cnt w q.1 % cnt w k)
  | Sum.inr q => innerLab (Sum.inl (cnt w q.1 % cnt w k)) (Sum.inl (cnt w (q.1 + 1) % cnt w k)) (Sum.inr q.1)
      (w q.1) q.2

section Local

variable {E C : Type*} {A A' B B' : E}

/-- The names are constant along the strands of one tangle. -/
theorem lab_next (c : E → C) (τ : Tangle) (e : Fin τ.size → E) {l l' z : C} (hA : c A = l) (hB : c B = l)
    (hA' : c A' = l') (hB' : c B' = l') (hl : τ.isClasp = false → l' = l) (he : ∀ r, c (e r) = innerLab l l' z τ r) :
    (∀ x ∈ τ.xs A A' B B' e, c x.uin = c x.uout ∧ c x.oin = c x.oout) ∧ ∀ j ∈ τ.js B B' e, c j.1 = c j.2.1 := by
  cases τ with
  | twist pos =>
    have h := hl rfl
    subst h
    simp only [innerLab] at he
    have h0 := he (0 : Fin 4); have h1 := he (1 : Fin 4); have h2 := he (2 : Fin 4); have h3 := he (3 : Fin 4)
    cases pos <;> simp [Tangle.xs, Tangle.js, Tangle.twistXs, Tangle.twistJs, hA, hB, hA', hB', h0, h1, h2, h3]
  | belt =>
    have h := hl rfl
    subst h
    simp only [Tangle.size] at he
    have h0 := he 0; have h1 := he 1; have h2 := he 2; have h3 := he 3; have h4 := he 4; have h5 := he 5
    have h6 := he 6; have h7 := he 7; have h8 := he 8
    simp only [innerLab] at h0 h1 h2 h3 h4 h5 h6 h7 h8
    simp [Tangle.xs, Tangle.js, Tangle.beltXs, Tangle.beltJs, hA, hB, hA', hB', h0, h1, h2, h3, h4, h5, h6, h7, h8]
  | clasp pos =>
    simp only [Tangle.size] at he
    have h0 := he 0; have h1 := he 1; have h2 := he 2; have h3 := he 3; have h4 := he 4
    simp only [innerLab] at h0 h1 h2 h3 h4
    cases pos <;>
      simp [Tangle.xs, Tangle.js, Tangle.claspXs, Tangle.claspJs, hA, hB, hA', hB', h0, h1, h2, h3, h4]

/-- The strands of one tangle join the edges with the same name. -/
theorem conn_block {S : E → E → Prop} (hS : Equivalence S) (τ : Tangle) (e : Fin τ.size → E)
    (hx : ∀ x ∈ τ.xs A A' B B' e, S x.uin x.uout ∧ S x.oin x.oout) (hj : ∀ j ∈ τ.js B B' e, S j.1 j.2.1) :
    (τ.isClasp = false → S A A' ∧ S B B') ∧ (τ.isClasp = true → S A B ∧ S A' B') ∧
      ∀ r, (innerLab (0 : Fin 3) 1 2 τ r = 0 → S (e r) A ∨ S (e r) B) ∧
        (innerLab (0 : Fin 3) 1 2 τ r = 1 → S (e r) A') ∧
        (innerLab (0 : Fin 3) 1 2 τ r = 2 → ∃ h : τ = .belt, S (e r) (e (h ▸ (2 : Fin 9)))) := by
  cases τ with
  | twist pos =>
    have t := @hS.trans
    have s := @hS.symm
    cases pos
    · simp only [Tangle.xs, Tangle.js, Tangle.twistXs, Tangle.twistJs, Bool.false_eq_true, if_false,
        Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton, forall_eq_or_imp, forall_eq] at hx hj
      obtain ⟨⟨a1, a2⟩, a3, a4⟩ := hx
      obtain ⟨b1, b2⟩ := hj
      refine ⟨fun _ => ⟨t a1 a4, t (s a2) (t (s b2) (t (s a3) (s b1)))⟩, fun h => absurd h (by decide), fun r => ?_⟩
      refine ⟨fun _ => ?_, fun h => absurd h (by simp [innerLab]), fun h => absurd h (by simp [innerLab])⟩
      change Fin 4 at r
      fin_cases r
      · exact Or.inl (s a1)
      · exact Or.inr a2
      · exact Or.inr (t b2 a2)
      · exact Or.inr (t a3 (t b2 a2))
    · simp only [Tangle.xs, Tangle.js, Tangle.twistXs, Tangle.twistJs, if_true,
        Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton, forall_eq_or_imp, forall_eq] at hx hj
      obtain ⟨⟨a2, a1⟩, a4, a3⟩ := hx
      obtain ⟨b1, b2⟩ := hj
      refine ⟨fun _ => ⟨t a1 a4, t (s a2) (t (s b2) (t (s a3) (s b1)))⟩, fun h => absurd h (by decide), fun r => ?_⟩
      refine ⟨fun _ => ?_, fun h => absurd h (by simp [innerLab]), fun h => absurd h (by simp [innerLab])⟩
      change Fin 4 at r
      fin_cases r
      · exact Or.inl (s a1)
      · exact Or.inr a2
      · exact Or.inr (t b2 a2)
      · exact Or.inr (t a3 (t b2 a2))
  | belt =>
    have t := @hS.trans
    have s := @hS.symm
    simp only [Tangle.xs, Tangle.js, Tangle.beltXs, Tangle.beltJs,
      Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton, forall_eq_or_imp, forall_eq] at hx hj
    obtain ⟨⟨a1, a2⟩, ⟨a3, a4⟩, ⟨a5, a6⟩, a7, a8⟩ := hx
    obtain ⟨b1, b2, b3⟩ := hj
    refine ⟨fun _ => ⟨t a1 a8, t (s a3) (s a6)⟩, fun h => absurd h (by decide), fun r => ?_⟩
    have c3 := s a4
    have c4 := t (s b1) c3
    have c5 := t (s a5) c4
    have c6 := t (s b2) c5
    have c7 := t (s a7) c6
    have c8 := t (s b3) c7
    change Fin 9 at r
    refine ⟨fun h => ?_, fun h => ?_, fun h => ⟨rfl, ?_⟩⟩
    · fin_cases r <;> first | exact Or.inl (s a1) | exact Or.inr a3 | exact absurd h (by decide)
    · fin_cases r <;> exact absurd h (by decide)
    · fin_cases r <;> first | exact absurd h (by decide) | exact hS.refl _ | assumption
  | clasp pos =>
    have t := @hS.trans
    have s := @hS.symm
    obtain ⟨f, hf⟩ : ∃ f : Fin 5 → E, f = e := ⟨e, rfl⟩
    subst hf
    have key : S A (f 1) ∧ S (f 1) (f 2) ∧ S (f 2) (f 3) ∧ S (f 3) B ∧ S B' (f 4) ∧ S (f 4) (f 0)
        ∧ S (f 0) A' := by
      cases pos <;>
      · simp only [Tangle.xs, Tangle.js, Tangle.claspXs, Tangle.claspJs, if_true, Bool.false_eq_true, if_false,
          Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton, forall_eq_or_imp, forall_eq] at hx hj
        obtain ⟨⟨a1, a2⟩, a3, a4⟩ := hx
        obtain ⟨b1, b2, b3⟩ := hj
        refine ⟨?_, b2, ?_, b3, b1, ?_, ?_⟩ <;> assumption
    obtain ⟨d1, d2, d3, d4, d5, d6, d7⟩ := key
    refine ⟨fun h => absurd h (by simp [Tangle.isClasp]), fun _ => ⟨t d1 (t d2 (t d3 d4)), s (t d5 (t d6 d7))⟩,
      fun r => ?_⟩
    change Fin 5 at r
    refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
    · change (![1, 0, 0, 0, 1] : Fin 5 → Fin 3) r = 0 at h
      fin_cases r
      · exact absurd h (by decide)
      · exact Or.inl (s d1)
      · exact Or.inl (s (t d1 d2))
      · exact Or.inr d4
      · exact absurd h (by decide)
    · change (![1, 0, 0, 0, 1] : Fin 5 → Fin 3) r = 1 at h
      fin_cases r
      · exact d7
      · exact absurd h (by decide)
      · exact absurd h (by decide)
      · exact absurd h (by decide)
      · exact t d6 d7
    · change (![1, 0, 0, 0, 1] : Fin 5 → Fin 3) r = 2 at h
      fin_cases r <;> exact absurd h (by decide)

theorem innerLab_eq (l l' z : C) (τ : Tangle) (r : Fin τ.size) :
    innerLab l l' z τ r = ![l, l', z] (innerLab (0 : Fin 3) 1 2 τ r) := by
  cases τ with
  | twist pos => rfl
  | belt => change Fin 9 at r; fin_cases r <;> rfl
  | clasp pos => change Fin 5 at r; fin_cases r <;> rfl

/-- The part of a tangle in the self-writhe, in a chain with `p` clasps. -/
def selfW (p : ℕ) : Tangle → ℤ
  | .twist pos => if pos then 2 else -2
  | .belt => 0
  | .clasp pos => if p = 1 then (if pos then 2 else -2) else 0

/-- The signs of the crossings of one tangle between edges with the same name. -/
theorem writhe_block [DecidableEq C] (c : E → C) (τ : Tangle) (e : Fin τ.size → E) {l l' z : C} (p : ℕ)
    (hA : c A = l) (hB' : c B' = l') (hl : τ.isClasp = false → l' = l)
    (hz : z ≠ l) (hp : τ.isClasp = true → (l' = l ↔ p = 1)) (he : ∀ r, c (e r) = innerLab l l' z τ r) :
    ((τ.xs A A' B B' e).map fun x => if c x.uin = c x.oin then (if x.pos then (1 : ℤ) else -1) else 0).sum
      = selfW p τ := by
  cases τ with
  | twist pos =>
    have h := hl rfl
    subst h
    simp only [innerLab] at he
    have h0 := he (0 : Fin 4); have h1 := he (1 : Fin 4); have h2 := he (2 : Fin 4); have h3 := he (3 : Fin 4)
    cases pos <;> simp [Tangle.xs, Tangle.twistXs, hA, h0, h1, h2, h3, selfW]
  | belt =>
    have h := hl rfl
    subst h
    simp only [Tangle.size] at he
    have h0 := he 0; have h1 := he 1; have h2 := he 2; have h4 := he 4; have h6 := he 6; have h8 := he 8
    simp only [innerLab] at h0 h1 h2 h4 h6 h8
    simp [Tangle.xs, Tangle.beltXs, hA, hB', h0, h1, h2, h4, h6, h8, selfW, hz, hz.symm]
  | clasp pos =>
    have hq := hp rfl
    simp only [Tangle.size] at he
    have h0 := he 0; have h2 := he 2; have h4 := he 4
    simp only [innerLab] at h0 h2 h4
    by_cases hll : l' = l
    · have hp1 := hq.1 hll
      subst hll
      cases pos <;> simp [Tangle.xs, Tangle.claspXs, hA, h0, h2, h4, selfW, hp1]
    · have hp1 : ¬ p = 1 := fun h => hll (hq.2 h)
      cases pos <;> simp [Tangle.xs, Tangle.claspXs, hA, h0, h2, h4, selfW, hp1, hll, Ne.symm hll]

end Local

/-! ### The components of a closed chain -/

theorem lab_eA (w : Fin k → Tangle) (i : Fin (k + 1)) : lab w (eA i) = Sum.inl (cnt w i % cnt w k) := rfl
theorem lab_eB (w : Fin k → Tangle) (i : Fin (k + 1)) : lab w (eB i) = Sum.inl (cnt w i % cnt w k) := rfl

/-- The names are constant along the strands. -/
theorem lab_const (w : Fin k → Tangle) {e e' : Edge w} (h : Next (chainCode w) e e') : lab w e = lab w e' := by
  have hb := fun i : Fin k => lab_next (A := eA i.castSucc) (A' := eA i.succ) (B := eB i.castSucc) (B' := eB i.succ)
    (lab w) (w i) (eI i) (l := Sum.inl (cnt w i % cnt w k)) (l' := Sum.inl (cnt w (i + 1) % cnt w k)) (z := Sum.inr i)
    rfl rfl rfl rfl (fun hc => by rw [cnt_succ, if_neg (by simp [hc]), add_zero]) (fun _ => rfl)
  cases h with
  | under h =>
    have h : _ ∈ (univ.val : Multiset (Fin k)).bind (blockXs w) := h
    obtain ⟨i, _, hi⟩ := Multiset.mem_bind.1 h
    exact ((hb i).1 _ hi).1
  | over h =>
    have h : _ ∈ (univ.val : Multiset (Fin k)).bind (blockXs w) := h
    obtain ⟨i, _, hi⟩ := Multiset.mem_bind.1 h
    exact ((hb i).1 _ hi).2
  | join h =>
    rcases Multiset.mem_add.1 h with h | h
    · obtain ⟨i, _, hi⟩ := Multiset.mem_bind.1 h
      exact (hb i).2 _ hi
    · simp only [closeJs, Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at h
      have hz : cnt w 0 % cnt w k = cnt w k % cnt w k := by rw [cnt_zero, Nat.zero_mod, Nat.mod_self]
      rcases h with rfl | rfl
      · change (Sum.inl (cnt w k % cnt w k) : ℕ ⊕ Fin k) = Sum.inl (cnt w 0 % cnt w k)
        rw [hz]
      · change (Sum.inl (cnt w 0 % cnt w k) : ℕ ⊕ Fin k) = Sum.inl (cnt w k % cnt w k)
        rw [hz]

/-- **The components of a closed chain** with at least one clasp are named by `lab`. -/
theorem isCompLabel_chain (w : Fin k → Tangle) (hp : 1 ≤ cnt w k) : IsCompLabel (chainCode w) (lab w) := by
  have hS : Equivalence (SameComp (chainCode w)) := Relation.EqvGen.is_equivalence _
  have t := @hS.trans
  have s := @hS.symm
  have hX : ∀ i, ∀ x ∈ blockXs w i, SameComp (chainCode w) x.uin x.uout ∧ SameComp (chainCode w) x.oin x.oout :=
    fun i x hx => by
      have h : x ∈ (chainCode w).xs := Multiset.mem_bind.2 ⟨i, Finset.mem_univ_val i, hx⟩
      exact ⟨.rel _ _ (.under h), .rel _ _ (.over h)⟩
  have hJ : ∀ i, ∀ j ∈ blockJs w i, SameComp (chainCode w) j.1 j.2.1 := fun i j hj =>
    .rel _ _ (.join (Multiset.mem_add.2 (Or.inl (Multiset.mem_bind.2 ⟨i, Finset.mem_univ_val i, hj⟩))))
  have hb := fun i => conn_block hS (w i) (eI i) (hX i) (hJ i)
  have hcl : SameComp (chainCode w) (eA (Fin.last k)) (eA 0) :=
    .rel _ _ (.join (j := (eA (Fin.last k), eA 0, -1)) (Multiset.mem_add.2 (Or.inr (by simp [closeJs]))))
  -- the two strands of a level lie on one component
  have hstep : ∀ i : Fin k, SameComp (chainCode w) (eA i.castSucc) (eB i.castSucc) ↔
      SameComp (chainCode w) (eA i.succ) (eB i.succ) := fun i => by
    cases hc : (w i).isClasp
    · obtain ⟨h1, h2⟩ := (hb i).1 hc
      exact ⟨fun h => t (s h1) (t h h2), fun h => t h1 (t h (s h2))⟩
    · obtain ⟨h1, h2⟩ := (hb i).2.1 hc
      exact ⟨fun _ => h2, fun _ => h1⟩
  have hall : ∀ i : Fin (k + 1), SameComp (chainCode w) (eA i) (eB i) ↔ SameComp (chainCode w) (eA 0) (eB 0) :=
    fun i => by
      induction i using Fin.induction with
      | zero => exact Iff.rfl
      | succ i ih => exact (hstep i).symm.trans ih
  have hAB : ∀ i : Fin (k + 1), SameComp (chainCode w) (eA i) (eB i) := by
    obtain ⟨i, hi⟩ := card_pos.1 hp
    simp only [mem_filter, mem_univ, true_and] at hi
    exact fun j => (hall j).2 ((hall i.castSucc).1 ((hb i).2.1 hi.2).1)
  -- levels with no clasp between them
  have hlev : ∀ (j : ℕ) (hj : j < k + 1) (i : ℕ) (hi : i ≤ j), cnt w i = cnt w j →
      SameComp (chainCode w) (eA ⟨i, by omega⟩) (eA ⟨j, hj⟩) := by
    intro j
    induction j with
    | zero => intro hj i hi _; obtain rfl : i = 0 := by omega
              exact hS.refl _
    | succ j ih =>
      intro hj i hi hc
      rcases Nat.lt_or_ge i (j + 1) with h | h
      · have h1 := cnt_mono w (show i ≤ j by omega)
        have h2 := cnt_succ w ⟨j, by omega⟩
        simp only at h2
        have h3 : (w ⟨j, by omega⟩).isClasp = false := by
          by_contra h4
          rw [Bool.not_eq_false] at h4
          rw [h4, if_pos rfl] at h2
          omega
        rw [h3] at h2
        simp only [Bool.false_eq_true, if_false, add_zero] at h2
        exact t (ih (by omega) i (by omega) (by omega)) ((hb ⟨j, by omega⟩).1 h3).1
      · obtain rfl : i = j + 1 := by omega
        exact hS.refl _
  have hrep : ∀ i : Fin (k + 1), ∃ j : Fin (k + 1), cnt w j = cnt w i % cnt w k ∧
      SameComp (chainCode w) (eA i) (eA j) := fun i => by
    have h1 := cnt_mono w (Nat.lt_succ_iff.1 i.isLt)
    rcases h1.lt_or_eq with h | h
    · exact ⟨i, (Nat.mod_eq_of_lt h).symm, hS.refl _⟩
    · refine ⟨0, by rw [h, Nat.mod_self]; exact cnt_zero w, ?_⟩
      exact t (hlev k (by omega) i (by omega) h) hcl
  have hmod : ∀ i j : Fin (k + 1), cnt w i % cnt w k = cnt w j % cnt w k → SameComp (chainCode w) (eA i) (eA j) :=
    fun i j h => by
      obtain ⟨i', h1, h2⟩ := hrep i
      obtain ⟨j', h3, h4⟩ := hrep j
      refine t h2 (t ?_ (s h4))
      rcases le_total (i' : ℕ) j' with h5 | h5
      · exact hlev j' j'.isLt i' h5 (by omega)
      · exact s (hlev i' i'.isLt j' h5 (by omega))
  -- every edge reaches a level or the front of its belt
  have hedge : ∀ e : Edge w, (∃ i : Fin (k + 1), lab w e = Sum.inl (cnt w i % cnt w k) ∧ SameComp (chainCode w) e (eA i))
      ∨ ∃ (i : Fin k) (h : w i = .belt), lab w e = Sum.inr i ∧ SameComp (chainCode w) e (eI i (h ▸ (2 : Fin 9))) := by
    rintro (⟨i, b⟩ | ⟨i, r⟩)
    · cases b
      · exact Or.inl ⟨i, rfl, hS.refl _⟩
      · exact Or.inl ⟨i, rfl, s (hAB i)⟩
    · obtain ⟨h0, h1, h2⟩ := (hb i).2.2 r
      have hf : lab w (eI i r) = ![Sum.inl (cnt w i % cnt w k), Sum.inl (cnt w (i + 1) % cnt w k), Sum.inr i]
          (innerLab (0 : Fin 3) 1 2 (w i) r) := innerLab_eq _ _ _ _ _
      generalize innerLab (0 : Fin 3) 1 2 (w i) r = v at h0 h1 h2 hf
      fin_cases v
      · refine Or.inl ⟨i.castSucc, hf, ?_⟩
        exact (h0 rfl).elim id fun h => t h (s (hAB _))
      · exact Or.inl ⟨i.succ, hf, h1 rfl⟩
      · obtain ⟨h, h'⟩ := h2 rfl
        exact Or.inr ⟨i, h, hf, h'⟩
  intro e e'
  constructor
  · intro h
    rcases hedge e with ⟨i, h1, h2⟩ | ⟨i, g, h1, h2⟩ <;> rcases hedge e' with ⟨j, h3, h4⟩ | ⟨j, g', h3, h4⟩
    · refine t h2 (t (hmod i j ?_) (s h4))
      rw [h1, h3] at h
      exact Sum.inl_injective h
    · rw [h1, h3] at h; exact absurd h Sum.inl_ne_inr
    · rw [h1, h3] at h; exact absurd h Sum.inr_ne_inl
    · rw [h1, h3] at h
      obtain rfl := Sum.inr_injective h
      exact t h2 (s h4)
  · intro h
    induction h with
    | rel x y h => exact lab_const w h
    | refl x => rfl
    | symm x y _ ih => exact ih.symm
    | trans x y z _ _ ih1 ih2 => exact ih1.trans ih2

/-- **The self-writhe of a closed chain.** -/
theorem selfWrithe_chainCode (w : Fin k → Tangle) : selfWrithe (chainCode w) (lab w) = ∑ i, selfW (cnt w k) (w i) := by
  rw [selfWrithe, chainCode, Multiset.map_bind, Multiset.sum_bind]
  change ∑ i, _ = _
  refine sum_congr rfl fun i _ => ?_
  have hc : (w i).isClasp → ((cnt w (i + 1) % cnt w k = cnt w i % cnt w k) ↔ cnt w k = 1) := fun hc => by
    have h1 := cnt_succ w i
    rw [if_pos hc] at h1
    have h2 := cnt_mono w (show (i : ℕ) + 1 ≤ k from i.isLt)
    rw [h1] at h2 ⊢
    constructor
    · intro h
      by_contra h3
      rw [Nat.mod_eq_of_lt (show cnt w i < cnt w k by omega)] at h
      rcases h2.lt_or_eq with h4 | h4
      · rw [Nat.mod_eq_of_lt h4] at h; omega
      · rw [h4, Nat.mod_self] at h; omega
    · intro h; rw [h, Nat.mod_one, Nat.mod_one]
  refine writhe_block (lab w) (w i) (eI i) (l := Sum.inl (cnt w i % cnt w k))
    (l' := Sum.inl (cnt w (i + 1) % cnt w k)) (z := Sum.inr i) (cnt w k) rfl rfl
    (fun h => by rw [cnt_succ, if_neg (by simp [h]), add_zero]) Sum.inr_ne_inl (fun h => ?_) (fun _ => rfl)
  exact Sum.inl_injective.eq_iff.trans (hc h)


end QOU.Mass.QuantumSl2.WhiteheadChain
