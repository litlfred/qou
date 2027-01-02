import HeckeTemperleyLieb.FlagOperators

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The homomorphism from the Hecke algebra to the operators on maximal chains

See `HeckeTemperleyLieb.FlagOperators` for the operators `flagOp i` and `posOp w` and for the rule
that this file rests on.
-/

namespace QOU.FlagHecke

open MaximalChains MaximalChains.Chain Equiv QOU.LinkCarrier QOU.SchurWeyl.HeckeCoset
  QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.PresTwBasis

variable {Λ : Type*} [Lattice Λ] [BoundedOrder Λ] [IsModularLattice Λ] {n : ℕ}
  [Fintype (Chain Λ (n + 1))] [DecidableEq (Chain Λ (n + 1))]
  [∀ i : Fin n, DecidableRel (Nbr (Λ := Λ) i)] (R : Type*) [CommRing R]

theorem posOp_mul_of_asc {q : ℕ} (hq : HasOrder Λ q) {w : Perm (Fin (n + 1))} {i : Fin n}
    (h : w i.castSucc < w i.succ) : posOp (Λ := Λ) R w * flagOp R i = posOp R (w * adjT i) := by
  rw [posOp_mul_flagOp R hq, if_pos h]

/-- **Reduced words.** The product of the operators along a reduced word of `w` is `posOp w`. -/
theorem prod_flagOp {q : ℕ} (hq : HasOrder Λ q) (u : List (Fin n)) (hu : u.length = ninv ((u.map adjT).prod)) :
    (u.map (flagOp (Λ := Λ) R)).prod = posOp R ((u.map adjT).prod) := by
  induction u using List.reverseRecOn with
  | nil => simp [posOp_one]
  | append_singleton u i ih =>
    rw [List.map_append, List.prod_append, List.length_append, List.map_singleton, List.prod_singleton,
      List.length_singleton] at hu
    rw [List.map_append, List.prod_append, List.map_append, List.prod_append, List.map_singleton,
      List.prod_singleton, List.map_singleton, List.prod_singleton]
    set v := (u.map adjT).prod with hv
    have h1 := ninv_mul_adjT_le v i
    have h2 : ninv v ≤ u.length := ninv_le_length u
    have h3 : v i.castSucc < v i.succ := by
      refine lt_of_le_of_ne (not_lt.1 fun hlt => ?_) (v.injective.ne (Fin.castSucc_lt_succ (i := i)).ne)
      have h4 := ninv_mul_adjT_of_lt (v * adjT i) i (by
        rw [Perm.mul_apply, Perm.mul_apply, adjT, swap_apply_left, swap_apply_right]; exact hlt)
      rw [mul_adjT_mul] at h4
      omega
    rw [ih (by omega), posOp_mul_of_asc R hq h3]

theorem flagOp_eq {q : ℕ} (hq : HasOrder Λ q) (i : Fin n) : flagOp (Λ := Λ) R i = posOp R (adjT i) := by
  have h := posOp_mul_of_asc (Λ := Λ) R hq (w := 1) (i := i) (Fin.castSucc_lt_succ (i := i))
  rwa [posOp_one, one_mul, one_mul] at h

theorem adjT_val (i : Fin n) (x : Fin (n + 1)) :
    (adjT i x : ℕ) = if (x : ℕ) = i then (i : ℕ) + 1 else if (x : ℕ) = i + 1 then (i : ℕ) else x := by
  rw [adjT, swap_apply_def]
  simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
  split_ifs <;> simp

theorem flagOp_quad {q : ℕ} (hq : HasOrder Λ q) (i : Fin n) :
    flagOp (Λ := Λ) R i * flagOp R i = ((q : R) - 1) • flagOp R i + (q : R) • 1 := by
  have h := posOp_mul_flagOp (Λ := Λ) R hq (adjT i) i
  rw [if_neg (by rw [Fin.lt_def, adjT_val, adjT_val]; simp), ← flagOp_eq R hq] at h
  rw [h, ← posOp_one, adjT, swap_mul_self]

theorem flagOp_mul {q : ℕ} (hq : HasOrder Λ q) {a b : Fin n} (h : a ≠ b) :
    flagOp (Λ := Λ) R a * flagOp R b = posOp R (adjT a * adjT b) := by
  have h' : (a : ℕ) ≠ b := fun e => h (Fin.ext e)
  rw [flagOp_eq R hq a, posOp_mul_of_asc R hq]
  rw [Fin.lt_def, adjT_val, adjT_val, Fin.coe_castSucc, Fin.val_succ]
  split_ifs <;> omega

theorem flagOp_mul_mul {q : ℕ} (hq : HasOrder Λ q) {a b : Fin n} (h : (b : ℕ) = a + 1 ∨ (a : ℕ) = b + 1) :
    flagOp (Λ := Λ) R a * flagOp R b * flagOp R a = posOp R (adjT a * adjT b * adjT a) := by
  rw [flagOp_mul R hq (fun e => by rw [e] at h; omega), posOp_mul_of_asc R hq]
  rw [Fin.lt_def, Perm.mul_apply, Perm.mul_apply, adjT_val, adjT_val, adjT_val, adjT_val, Fin.coe_castSucc,
    Fin.val_succ]
  rcases h with h | h <;> split_ifs <;> omega

theorem adjT_braid {a b : Fin n} (h : (b : ℕ) = a + 1) :
    adjT a * adjT b * adjT a = adjT b * adjT a * adjT b := by
  have e : b.castSucc = a.succ := Fin.ext h
  have h1 : a.castSucc ≠ a.succ := (Fin.castSucc_lt_succ (i := a)).ne
  have h2 : a.castSucc ≠ b.succ := fun e => by
    have := congrArg Fin.val e
    rw [Fin.coe_castSucc, Fin.val_succ] at this; omega
  have h3 : b.succ ≠ a.succ := e ▸ (Fin.castSucc_lt_succ (i := b)).ne'
  rw [adjT, adjT, e, swap_mul_swap_mul_swap h1 h2, swap_comm a.castSucc, swap_comm a.succ b.succ,
    swap_mul_swap_mul_swap h3 h2.symm, swap_comm]

theorem adjT_comm {a b : Fin n} (h : (a : ℕ) + 2 ≤ b) : adjT a * adjT b = adjT b * adjT a := by
  refine Equiv.ext fun x => Fin.ext ?_
  simp only [Perm.mul_apply, adjT_val]
  split_ifs <;> omega

/-- The operators, indexed by the natural numbers. -/
def flagGen (k : ℕ) : Op R (Chain Λ (n + 1)) := if h : k < n then flagOp R ⟨k, h⟩ else 0

omit [IsModularLattice Λ] in
theorem flagGen_of_lt {i : ℕ} (hi : i < n) : flagGen (Λ := Λ) (n := n) R i = flagOp R ⟨i, hi⟩ := dif_pos hi

/-- **The operators satisfy the relations of the Hecke algebra** with `T² = (q-1) T + q`. -/
theorem heckeFamily {q : ℕ} (hq : HasOrder Λ q) :
    HeckeFamily n ((q : R) - 1) (q : R) (flagGen (Λ := Λ) (n := n) R) where
  quad i hi := by rw [flagGen_of_lt R hi]; exact flagOp_quad R hq _
  braid i hi := by
    rw [flagGen_of_lt R hi, flagGen_of_lt R (i.lt_succ_self.trans hi), flagOp_mul_mul R hq (Or.inl rfl),
      flagOp_mul_mul R hq (Or.inr rfl), adjT_braid rfl]
  comm i j hij hj := by
    rw [flagGen_of_lt R hj, flagGen_of_lt R (show i < n by omega),
      flagOp_mul R hq (fun e => by have := congrArg Fin.val e; simp only at this; omega),
      flagOp_mul R hq (fun e => by have := congrArg Fin.val e; simp only at this; omega), adjT_comm hij]

/-- The homomorphism from the Hecke algebra to the operators on maximal chains. -/
noncomputable def heckeHom {q : ℕ} (hq : HasOrder Λ q) :
    Pres n ((q : R) - 1) (q : R) →ₐ[R] Op R (Chain Λ (n + 1)) := lift (heckeFamily R hq)

theorem heckeHom_pgen {q : ℕ} (hq : HasOrder Λ q) (i : Fin n) :
    heckeHom (Λ := Λ) R hq (pgen n _ _ i) = flagOp R i := by
  rw [heckeHom, lift_pgen _ i.2, flagGen_of_lt R i.2]

/-- `T_w` goes to the sum over the chains in position `w`. -/
theorem heckeHom_Tw {q : ℕ} (hq : HasOrder Λ q) (w : Perm (Fin (n + 1))) :
    heckeHom (Λ := Λ) R hq (Tw n _ _ w) = posOp R w := by
  rw [Tw, map_list_prod, List.map_map]
  have h := prod_flagOp (Λ := Λ) R hq (stdWord n w) (by rw [stdWord_prod_eq, stdWord_length])
  rw [stdWord_prod_eq] at h
  rw [← h]
  congr 1
  exact List.map_congr_left fun i _ => heckeHom_pgen R hq i

omit [∀ i : Fin n, DecidableRel (Nbr (Λ := Λ) i)] in
theorem ent_sum_posOp (κ : Perm (Fin (n + 1)) → R) (c d : Chain Λ (n + 1)) :
    ent (∑ w, κ w • posOp (Λ := Λ) R w) c d = κ (c.pos d) := by
  have h : ∀ s : Finset (Perm (Fin (n + 1))),
      ent (∑ w ∈ s, κ w • posOp (Λ := Λ) R w) c d = ∑ w ∈ s, κ w * ent (posOp (Λ := Λ) R w) c d := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, ent_add, ih, ent_smul]
  rw [h]
  simp [posOp, ent_ker]

variable [Nontrivial R]

theorem heckeHom_eq_sum {q : ℕ} (hq : HasOrder Λ q) (x : Pres n ((q : R) - 1) (q : R)) :
    heckeHom (Λ := Λ) R hq x = ∑ w, (twBasis n _ _).repr x w • posOp R w := by
  conv_lhs => rw [← (twBasis n ((q : R) - 1) (q : R)).sum_repr x]
  rw [map_sum]
  exact Finset.sum_congr rfl fun w _ => by rw [map_smul, twBasis_apply, heckeHom_Tw]

/-- **The Hecke algebra acts faithfully** when every relative position occurs. -/
theorem heckeHom_injective {q : ℕ} (hq : HasOrder Λ q)
    (hall : ∀ w : Perm (Fin (n + 1)), ∃ c d : Chain Λ (n + 1), c.pos d = w) :
    Function.Injective (heckeHom (Λ := Λ) (n := n) R hq) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  rw [heckeHom_eq_sum] at hx
  refine (twBasis n _ _).repr.map_eq_zero_iff.1 (Finsupp.ext fun w => ?_)
  obtain ⟨c, d, h⟩ := hall w
  have h1 := ent_congr hx c d
  rw [ent_sum_posOp, h, ent_zero] at h1
  exact h1

/-- **The image** consists of the operators whose coefficients depend only on the relative position. -/
theorem mem_range_heckeHom {q : ℕ} (hq : HasOrder Λ q) (M : Op R (Chain Λ (n + 1))) :
    M ∈ (heckeHom (Λ := Λ) R hq).range ↔ ∃ κ : Perm (Fin (n + 1)) → R, ∀ c d, ent M c d = κ (c.pos d) := by
  constructor
  · rintro ⟨x, rfl⟩
    refine ⟨fun w => (twBasis n _ _).repr x w, fun c d => ?_⟩
    show ent (heckeHom R hq x) c d = _
    rw [heckeHom_eq_sum, ent_sum_posOp]
  · rintro ⟨κ, h⟩
    refine ⟨∑ w, κ w • Tw n _ _ w, ?_⟩
    show heckeHom R hq _ = M
    rw [map_sum]
    refine Op.ext_ent fun c d => ?_
    rw [h, ← ent_sum_posOp R κ]
    exact ent_congr (Finset.sum_congr rfl fun w _ => by rw [map_smul, heckeHom_Tw]) c d

omit R [CommRing R] [Nontrivial R] [IsModularLattice Λ] in
theorem card_ne {q : ℕ} (hq : HasOrder Λ q) (c : Chain Λ (n + 1)) (i : Fin n) :
    (Finset.univ.filter fun d => Nbr i c d ∧ c ≠ d).card = q := by
  have h1 : (Finset.univ.filter fun d => Nbr i c d ∧ c ≠ d) = (Finset.univ.filter fun d => Nbr i c d).erase c := by
    ext d; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase]
    exact ⟨fun h => ⟨h.2.symm, h.1⟩, fun h => ⟨h.2, h.1.symm⟩⟩
  rw [h1, Finset.card_erase_of_mem (by simp [Nbr.refl]), card_nbr hq]
  rfl

omit R [CommRing R] [Nontrivial R] in
/-- **The number of chains in position `w`** to a given one is `q` to the number of inversions of `w`. -/
theorem card_pos {q : ℕ} (hq : HasOrder Λ q) (c : Chain Λ (n + 1)) (w : Perm (Fin (n + 1))) :
    (Finset.univ.filter fun d => c.pos d = w).card = q ^ ninv w := by
  have h1 : ∀ i : Fin n, flagOp (Λ := Λ) ℤ i (fun _ => 1) = (q : ℤ) • (fun _ => 1 : Sp ℤ (Chain Λ (n + 1))) := by
    intro i
    ext d
    show ∑ e, (if Nbr i d e ∧ d ≠ e then (1 : ℤ) else 0) * 1 = (q : ℤ) * 1
    simp only [mul_one]
    rw [Finset.sum_boole, card_ne hq]
  have h2 : ∀ u : List (Fin n), (u.map (flagOp (Λ := Λ) ℤ)).prod (fun _ => 1)
      = ((q : ℤ) ^ u.length) • (fun _ => 1 : Sp ℤ (Chain Λ (n + 1))) := by
    intro u
    induction u with
    | nil => simp
    | cons i u ih =>
      rw [List.map_cons, List.prod_cons, Module.End.mul_apply, ih, map_smul, h1, smul_smul, List.length_cons, pow_succ]
  have h3 := h2 (stdWord n w)
  rw [prod_flagOp ℤ hq _ (by rw [stdWord_prod_eq, stdWord_length]), stdWord_prod_eq, stdWord_length] at h3
  have h4 := congrArg (fun f : Sp ℤ (Chain Λ (n + 1)) => f c) h3
  have h5 : ∑ d, (if c.pos d = w then (1 : ℤ) else 0) * 1 = (q : ℤ) ^ ninv w * 1 := h4
  simp only [mul_one] at h5
  rw [Finset.sum_boole] at h5
  exact_mod_cast h5

omit R [CommRing R] [Nontrivial R] in
/-- The number of maximal chains is the sum of `q` to the number of inversions, over all permutations. -/
theorem card_chain {q : ℕ} (hq : HasOrder Λ q) (c : Chain Λ (n + 1)) :
    Fintype.card (Chain Λ (n + 1)) = ∑ w : Perm (Fin (n + 1)), q ^ ninv w := by
  rw [← Finset.card_univ, Finset.card_eq_sum_card_fiberwise (f := fun d => c.pos d) (t := Finset.univ) (by simp)]
  exact Finset.sum_congr rfl fun w _ => card_pos hq c w

omit R [CommRing R] [Nontrivial R] in
/-- Every permutation is the position of some chain relative to a given one, when `q > 0`. -/
theorem exists_pos_eq {q : ℕ} (hq : HasOrder Λ q) (h0 : 0 < q) (c : Chain Λ (n + 1)) (w : Perm (Fin (n + 1))) :
    ∃ d, c.pos d = w := by
  have h : 0 < (Finset.univ.filter fun d => c.pos d = w).card := by
    rw [card_pos hq]; exact Nat.pow_pos h0
  obtain ⟨d, hd⟩ := Finset.card_pos.1 h
  exact ⟨d, (Finset.mem_filter.1 hd).2⟩

/-- **The Hecke algebra acts faithfully** on the maximal chains of every such lattice that has one, when
`q > 0`. -/
theorem heckeHom_injective_of_pos {q : ℕ} (hq : HasOrder Λ q) (h0 : 0 < q) (c : Chain Λ (n + 1)) :
    Function.Injective (heckeHom (Λ := Λ) (n := n) R hq) :=
  heckeHom_injective R hq fun w => ⟨c, exists_pos_eq hq h0 c w⟩

end QOU.FlagHecke
