import HeckeTemperleyLieb.JonesKnotModEight

/-!
# The Jones polynomial of a link at `t = i`

Jones 1985, in the remark after Corollary 20: `V_L(i)` "may be zero and is always plus or minus a power of two otherwise". For a link with
an even number of components the power is one of `√2`: for every closed braid with `p` components, where `t² = −1`,

  `V² = 0` or `V² = 2^{p − 1}` (`jones_fourth_root_links`),

in every commutative ring. The unlink with two components has `V² = 2` (`jones_unlink_two_sq`).

Proof. Let `B` be the operator of the braid in the Clifford algebra and `v` its coefficients at `0`, with `V² = 2^m v(0)²` and `∑ v(S)² = 1`. Let
`C` be a cycle of the permutation of the braid, and `e_C` the product of the generators `e_j`, `j ∈ C`. Then `B e_C = ± e_C B`. If the
sign is `−` for some `C`, then `v(0) = 0`. If it is `+` for every `C`, then `v(S) = 0` except where `S` has an even number of elements in
each cycle, and all these `v(S)²` are equal; there are `2^{m + 1 − p}` such `S`.
-/

universe u

namespace QOU.LinkCarrier

open Equiv QOU.SchurWeyl.MarkovTraceAtOne

variable {R : Type*} [CommRing R] {s : Rˣ} {h : R} (hs : Root s h) {m : ℕ}

theorem sgn_cases (x : ZMod 2) : sgn R x = 1 ∨ sgn R x = -1 := by unfold sgn; split_ifs <;> simp

/-- The product of the generators in a set, up to sign. -/
def genSet (R : Type*) [CommRing R] (C : Finset (Fin (m + 1))) : Op R (Vec m) := weyl R (∑ j ∈ C, unitVec j) (∑ j ∈ C, pre j)

theorem cliff_genSet (b : Braid m) (C : Finset (Fin (m + 1))) : ∃ x : ZMod 2,
    (cliff hs m b : Op R (Vec m)) * genSet R C = sgn R x • (genSet R (C.map (permHom m b).toEmbedding) * cliff hs m b) := by
  induction C using Finset.induction_on with
  | empty =>
    refine ⟨0, ?_⟩
    simp only [genSet, Finset.map_empty, Finset.sum_empty, weyl_zero, mul_one, one_mul, sgn_zero, one_smul]
  | insert j C hj ih =>
    obtain ⟨x, hx⟩ := ih
    obtain ⟨y, hy⟩ := cliff_gen hs b j
    have key : ∀ (k : Fin (m + 1)) (D : Finset (Fin (m + 1))), k ∉ D → ∃ z : ZMod 2, genSet R (insert k D) = sgn R z • (weylGen R k * genSet R D) :=
      fun k D hk => ⟨pre k (∑ j ∈ D, unitVec j), by
        rw [weylGen, genSet, genSet, weyl_mul_weyl, smul_smul, sgn_sq, one_smul, Finset.sum_insert hk, Finset.sum_insert hk]⟩
    obtain ⟨z, hz⟩ := key j C hj
    obtain ⟨z', hz'⟩ := key (permHom m b j) (C.map (permHom m b).toEmbedding) (by simpa using hj)
    refine ⟨z + y + x + z', ?_⟩
    rw [Finset.map_insert, hz, Equiv.coe_toEmbedding, hz', mul_smul_comm, ← mul_assoc, hy, smul_mul_assoc, mul_assoc, hx, mul_smul_comm,
      smul_mul_assoc, smul_smul, smul_smul, smul_smul, ← mul_assoc, sgn_add, sgn_add, sgn_add]
    congr 1
    linear_combination (-(sgn R z * sgn R y * sgn R x)) * sgn_sq (R := R) z'

/-- The first column at vectors of odd weight. -/
theorem cliff_odd' (b : Braid m) (S : Vec m) (hS : ∑ k, S k = 1) : ent (cliff hs m b : Op R (Vec m)) S 0 = 0 := by
  have h1 := comm_cliff hs (M := weyl R (0 : Vec m) (∑ k, coord k)) (fun i => weyl_comm (by
    rw [map_zero, AddMonoidHom.finset_sum_apply, Finset.sum_congr rfl fun k _ => map_add (coord k) _ _, Finset.sum_add_distrib]
    simp only [coord_unitVec, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    decide)) b
  have h2 := ent_congr h1 S 0
  rw [mul_weyl, weyl_mul, add_zero, add_zero, map_zero, sgn_zero, mul_one, AddMonoidHom.finset_sum_apply,
    show ∑ k, coord k S = 1 from hS, sgn_one] at h2
  exact pow_two_cancel hs 1 (by linear_combination -h2)

theorem hom_eq_sum (l : Vec m →+ ZMod 2) (S : Vec m) : l S = ∑ k, S k * l (unitVec k) := by
  have h2 : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
  conv_lhs => rw [← Finset.univ_sum_single S, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rcases h2 (S k) with e | e
  · rw [e, Pi.single_zero, map_zero, zero_mul]
  · rw [e, one_mul]; rfl

/-- The commutation of `B` with `e_C`, at the first column. -/
theorem cycle_sign (b : Braid m) (C : Finset (Fin (m + 1))) (hC : C.map (permHom m b).toEmbedding = C) : ∃ x : ZMod 2, ∀ S : Vec m,
    ∑ k, S k = 0 → ent (cliff hs m b : Op R (Vec m)) S 0 = sgn R (x + ∑ k ∈ C, S k) * ent (cliff hs m b : Op R (Vec m)) S 0 := by
  obtain ⟨x, hx⟩ := cliff_genSet hs b C
  refine ⟨x, fun S hS => ?_⟩
  rw [hC] at hx
  have h1 := ent_congr hx (S + ∑ j ∈ C, unitVec j) 0
  rw [genSet, mul_weyl, zero_add, map_zero, sgn_zero, mul_one, cliff_col, ent_smul, weyl_mul, add_assoc, vec_add_self,
    add_zero] at h1
  have h2 : rho (∑ j ∈ C, unitVec j) S + (∑ j ∈ C, pre j) S = ∑ k ∈ C, S k := by
    rw [← AddMonoidHom.add_apply, hom_eq_sum]
    have h3 : ∀ k, (rho (∑ j ∈ C, unitVec j) + ∑ j ∈ C, pre j) (unitVec k) = (C.card : ZMod 2) - if k ∈ C then 1 else 0 := fun k => by
      rw [AddMonoidHom.add_apply, rho_unitVec, map_sum, AddMonoidHom.finset_sum_apply, ← Finset.sum_add_distrib]
      have h4 : ∀ j, pre k (unitVec j) + pre j (unitVec k) = 1 - if j = k then 1 else 0 := fun j => by
        rw [pre_unitVec, pre_unitVec]
        rcases lt_trichotomy j k with h | h | h
        · rw [if_pos h, if_neg h.not_gt, if_neg h.ne]; decide
        · rw [h, if_neg (lt_irrefl _), if_pos rfl]; decide
        · rw [if_neg h.not_gt, if_pos h, if_neg h.ne']; decide
      rw [Finset.sum_congr rfl fun j _ => h4 j, Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, mul_one, Finset.sum_ite_eq']
    rw [Finset.sum_congr rfl fun k _ => by rw [h3 k, mul_sub], Finset.sum_sub_distrib, ← Finset.sum_mul, hS, zero_mul, zero_sub, CharTwo.neg_eq]
    simp
  rw [← h2, sgn_add, sgn_add]
  linear_combination sgn R (rho (∑ j ∈ C, unitVec j) S) * h1
    - ent (cliff hs m b : Op R (Vec m)) S 0 * sgn_sq (R := R) (rho (∑ j ∈ C, unitVec j) S)

/-! ## The cycles of the permutation -/

section Cycles
variable (π : Perm (Fin (m + 1)))

/-- The set of cycles. -/
abbrev Cyc := Quotient (Perm.SameCycle.setoid π)

instance : DecidableEq (Cyc π) := @Quotient.decidableEq _ (Perm.SameCycle.setoid π) fun a b => inferInstanceAs (Decidable (π.SameCycle a b))

instance : Fintype (Cyc π) := @Quotient.fintype _ _ (Perm.SameCycle.setoid π) fun a b => inferInstanceAs (Decidable (π.SameCycle a b))

/-- The cycle of an element. -/
def cyc (k : Fin (m + 1)) : Cyc π := Quotient.mk (Perm.SameCycle.setoid π) k

/-- The sums of the coordinates over the cycles. -/
def cycSum : Vec m →+ (Cyc π → ZMod 2) where
  toFun S := fun c => ∑ k, if cyc π k = c then S k else 0
  map_zero' := by ext c; simp
  map_add' S T := by
    ext c
    rw [Pi.add_apply, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun k _ => by split_ifs <;> simp

theorem cycSum_surjective : Function.Surjective (cycSum π) := by
  intro a
  refine ⟨fun k => if k = (cyc π k).out then a (cyc π k) else 0, ?_⟩
  ext c
  change ∑ k, (if cyc π k = c then (if k = (cyc π k).out then a (cyc π k) else 0) else 0) = a c
  have hc : cyc π c.out = c := Quotient.out_eq c
  rw [Finset.sum_eq_single c.out]
  · rw [if_pos hc, hc, if_pos rfl]
  · intro k _ hk
    by_cases h : cyc π k = c
    · rw [if_pos h, h, if_neg hk]
    · rw [if_neg h]
  · simp

/-- There are `2^{m + 1 − p}` vectors with even sums over the `p` cycles. -/
theorem card_cycSum : 2 ^ Nat.card (Cyc π) * (Finset.univ.filter fun S : Vec m => cycSum π S = 0).card = 2 ^ (m + 1) := by
  have h1 := AddSubgroup.card_mul_index (cycSum π).ker
  rw [AddSubgroup.index_ker, AddMonoidHom.range_eq_top.2 (cycSum_surjective π), AddSubgroup.card_top, Nat.card_eq_fintype_card,
    Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_fun, Fintype.card_fun, ZMod.card, Fintype.card_fin] at h1
  rw [← h1, mul_comm, Nat.card_eq_fintype_card]
  congr 1
  exact (Fintype.card_of_subtype _ fun S => by simp [AddMonoidHom.mem_ker]).symm

theorem eq_of_sameCycle {X : Type*} {g : Fin (m + 1) → X} (hg : ∀ j, g (π j) = g j) {i j : Fin (m + 1)} (h : π.SameCycle i j) : g i = g j := by
  obtain ⟨z, rfl⟩ := h
  induction z using Int.induction_on with
  | zero => rfl
  | succ n ih => rw [ih, add_comm (n : ℤ) 1, zpow_one_add, Perm.mul_apply, hg]
  | pred n ih =>
    rw [ih, ← hg ((π ^ (-(n : ℤ) - 1)) i), ← Perm.mul_apply, ← zpow_one_add]
    congr 3; ring

/-- A function which does not change when a unit vector is moved along a cycle has the value at `0` where the sums over the cycles are
even. -/
theorem eq_of_cycSum {X : Type*} {f : Vec m → X} (hf : ∀ S j, f (S + unitVec (π j)) = f (S + unitVec j)) {S : Vec m} (hS : cycSum π S = 0) :
    f S = f 0 := by
  have h2 : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
  have key : ∀ (t : Finset (Fin (m + 1))) (U : Vec m), f (U + ∑ j ∈ t, S j • unitVec j) = f (U + ∑ j ∈ t, S j • unitVec (cyc π j).out) := by
    intro t
    induction t using Finset.induction_on with
    | empty => intro U; rfl
    | insert j t hj ih =>
      intro U
      rw [Finset.sum_insert hj, Finset.sum_insert hj, ← add_assoc, ← add_assoc, ih]
      rcases h2 (S j) with e | e
      · rw [e, zero_smul, zero_smul]
      · rw [e, one_smul, one_smul, add_right_comm, add_right_comm U (unitVec (Quotient.out _))]
        exact eq_of_sameCycle π (g := fun j => f (_ + unitVec j)) (hf _) (Perm.SameCycle.symm (Quotient.mk_out (s := Perm.SameCycle.setoid π) j))
  have h1 : ∑ j, S j • unitVec j = S := by
    conv_rhs => rw [← Finset.univ_sum_single S]
    refine Finset.sum_congr rfl fun j _ => ?_
    rcases h2 (S j) with e | e
    · rw [e, zero_smul, Pi.single_zero]
    · rw [e, one_smul]; rfl
  have h3 : ∑ j, S j • (unitVec (cyc π j).out : Vec m) = 0 := by
    ext k
    rw [Finset.sum_apply, Pi.zero_apply]
    by_cases hk : k = (cyc π k).out
    · have h4 := congrFun hS (cyc π k)
      change ∑ j, (if cyc π j = cyc π k then S j else 0) = 0 at h4
      rw [← h4]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Pi.smul_apply, smul_eq_mul, unitVec, Pi.single_apply]
      by_cases h5 : cyc π j = cyc π k
      · rw [if_pos h5, h5, if_pos hk, mul_one]
      · rw [if_neg h5, if_neg fun h => h5 ?_, mul_zero]
        rw [h]; exact (Quotient.out_eq (cyc π j)).symm
    · refine Finset.sum_eq_zero fun j _ => ?_
      rw [Pi.smul_apply, smul_eq_mul, unitVec, Pi.single_apply, if_neg fun h => hk ?_, mul_zero]
      have : cyc π k = cyc π j := by rw [h]; exact Quotient.out_eq (cyc π j)
      rw [this]; exact h
  have h4 := key Finset.univ 0
  rwa [zero_add, zero_add, h1, h3] at h4

end Cycles

/-! ## The value -/

theorem two_pow_mul_sq_links (b : Braid m) : ent (cliff hs m b : Op R (Vec m)) 0 0 = 0
    ∨ 2 ^ (m + 1) * ent (cliff hs m b : Op R (Vec m)) 0 0 ^ 2 = 2 ^ components (close ⟨m, b⟩) := by
  set π := permHom m b with hπ
  set v : Vec m → R := fun S => ent (cliff hs m b : Op R (Vec m)) S 0 with hv
  have hsg : ∀ x : ZMod 2, sgn R x ^ 2 = 1 := fun x => by rw [pow_two, sgn_sq]
  have h01 : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
  let C : Cyc π → Finset (Fin (m + 1)) := fun c => Finset.univ.filter fun k => cyc π k = c
  have hC : ∀ c, (C c).map π.toEmbedding = C c := fun c => by
    ext k
    simp only [C, Finset.mem_map_equiv, Finset.mem_filter, Finset.mem_univ, true_and]
    have : cyc π (π.symm k) = cyc π k := Quotient.sound (s := Perm.SameCycle.setoid π) ⟨1, by simp⟩
    rw [this]
  have hsum : ∀ c (S : Vec m), ∑ k ∈ C c, S k = cycSum π S c := fun c S => Finset.sum_filter _ _
  choose x hx using fun c => cycle_sign hs b (C c) (hC c)
  change ∀ c S, _ → v S = _ * v S at hx
  by_cases h1 : ∃ c, x c = 1
  · left
    obtain ⟨c, hc⟩ := h1
    have h2 := hx c 0 (by simp)
    rw [hc, show ∑ k ∈ C c, (0 : Vec m) k = 0 by simp, add_zero, sgn_one] at h2
    exact pow_two_cancel hs 1 (by linear_combination h2)
  · right
    have h0 : ∀ c, x c = 0 := fun c => (h01 (x c)).resolve_right fun h => h1 ⟨c, h⟩
    have h2 : ∀ S, cycSum π S ≠ 0 → v S = 0 := fun S hS => by
      rcases h01 (∑ k, S k) with e | e
      · obtain ⟨c, hc⟩ := Function.ne_iff.1 hS
        have h3 := hx c S e
        rw [h0, zero_add, hsum, (h01 _).resolve_left hc, sgn_one] at h3
        exact pow_two_cancel hs 1 (by linear_combination h3)
      · exact cliff_odd' hs b S e
    have h3 : ∀ S j, v (S + unitVec (π j)) ^ 2 = v (S + unitVec j) ^ 2 := fun S j => by
      obtain ⟨y, hy⟩ := cliff_gen hs b j
      have h2 := ent_congr hy S 0
      rw [weylGen, mul_weyl, zero_add, map_zero, sgn_zero, mul_one, cliff_col, ent_smul, weylGen, weyl_mul] at h2
      have h3 := congrArg (· ^ 2) h2
      simp only [mul_pow, hsg, one_mul] at h3
      exact h3.symm
    have h4 : ∑ S, v S ^ 2 = 1 := cliff_norm hs b
    have h5 : ∑ S, v S ^ 2 = ((Finset.univ.filter fun S : Vec m => cycSum π S = 0).card : R) * v 0 ^ 2 := by
      rw [← nsmul_eq_mul, ← Finset.sum_const, Finset.sum_filter]
      refine Finset.sum_congr rfl fun S _ => ?_
      by_cases hS : cycSum π S = 0
      · rw [if_pos hS]; exact eq_of_cycSum π (f := fun S => v S ^ 2) h3 hS
      · rw [if_neg hS, h2 S hS]; ring
    have h6 := congrArg (Nat.cast : ℕ → R) (card_cycSum π)
    push_cast at h6
    change 2 ^ (m + 1) * v 0 ^ 2 = 2 ^ Nat.card (Cyc π)
    rw [← h6, mul_assoc, ← h5, h4, mul_one]

include hs in
/-- The value at `t² = −1`, where `2` is a unit. -/
theorem jones_links_of_root {V : BraidClosure → R} (hV : IsJones s V) (c : BraidClosure) : V c ^ 2 = 0 ∨ V c ^ 2 = 2 ^ (components c - 1) := by
  induction c using Quot.ind with
  | mk p =>
    obtain ⟨m, b⟩ := p
    change V (close ⟨m, b⟩) ^ 2 = 0 ∨ V (close ⟨m, b⟩) ^ 2 = 2 ^ (components (close ⟨m, b⟩) - 1)
    rw [jones_eq_cliff hs hV, mul_pow, ← pow_mul, mul_comm m 2, pow_mul, neg_sq, hs.delta_sq]
    refine (two_pow_mul_sq_links hs b).imp (fun h => by rw [h]; ring) fun h => pow_two_cancel hs 1 ?_
    obtain ⟨k, hk⟩ : ∃ k, components (close ⟨m, b⟩) = k + 1 := ⟨_, (Nat.succ_pred_eq_of_pos (components_pos _)).symm⟩
    rw [hk] at h ⊢
    rw [Nat.add_sub_cancel]
    linear_combination h

open LaurentPolynomial in
theorem dvd_quart {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V) {c : BraidClosure} {k : ℕ}
    {W : BraidClosure → QRing} (hW : IsJones qroot W) (h : W c ^ 2 = (k : QRing)) : Polynomial.toLaurent quart ∣ V c ^ 2 - (k : ℤ[T;T⁻¹]) := by
  rw [hV.eq_eval hW] at h
  obtain ⟨N, p, hp⟩ := exists_T_pow (V c ^ 2 - (k : ℤ[T;T⁻¹]))
  have h2 : quart ∣ p := dvd_of_eval_qroot (by
    rw [hp, map_mul, map_sub, map_pow, h, map_natCast, sub_self, zero_mul])
  have h3 := _root_.map_dvd Polynomial.toLaurent h2
  rw [hp] at h3
  exact ((isUnit_T _).dvd_mul_right).1 h3

open LaurentPolynomial in
/-- **The Jones polynomial of a link where `t² = −1`** (Jones 1985, remark after Corollary 20): for a closed braid with `p` components,
`V² = 0` or `V² = 2^{p − 1}`. Which of the two is the case does not depend on the ring. -/
theorem jones_fourth_root_links (c : BraidClosure) :
    (∀ {R : Type u} [CommRing R] {s : Rˣ}, (s : R) ^ 4 = -1 → ∀ {V : BraidClosure → R}, IsJones s V → V c ^ 2 = 0)
    ∨ (∀ {R : Type u} [CommRing R] {s : Rˣ}, (s : R) ^ 4 = -1 → ∀ {V : BraidClosure → R}, IsJones s V → V c ^ 2 = 2 ^ (components c - 1)) := by
  obtain ⟨U, hU⟩ := exists_isJones_laurent
  obtain ⟨W, hW, -⟩ := existsUnique_isJones qroot
  have key : ∀ k : ℕ, W c ^ 2 = (k : QRing) → ∀ {R : Type u} [CommRing R] {s : Rˣ}, (s : R) ^ 4 = -1 →
      ∀ {V : BraidClosure → R}, IsJones s V → V c ^ 2 = (k : R) := fun k hk {R} _ {s} hs {V} hV => by
    have h := _root_.map_dvd (eval₂ (Int.castRingHom R) s) (dvd_quart hU hW hk)
    have h0 : eval₂ (Int.castRingHom R) s (Polynomial.toLaurent quart) = 0 := by
      simp only [quart, map_add, map_pow, map_one, Polynomial.toLaurent_X, eval₂_T, zpow_one]
      rw [hs, neg_add_cancel]
    rw [h0, zero_dvd_iff, map_sub, map_pow, map_natCast, ← hU.eq_eval hV] at h
    exact sub_eq_zero.1 h
  rcases jones_links_of_root qroot_root hW c with h | h
  · left; intro R _ s hs V hV
    rw [key 0 (by rw [h, Nat.cast_zero]) hs hV, Nat.cast_zero]
  · right; intro R _ s hs V hV
    rw [key (2 ^ (components c - 1)) (by rw [h]; push_cast; rfl) hs hV]; push_cast; rfl

/-- The unlink with two components has `V² = 2`, so the power is not always one of `2`. -/
theorem jones_unlink_two_sq (hs4 : (s : R) ^ 4 = -1) {V : BraidClosure → R} (hV : IsJones s V) : V (close ⟨1, 1⟩) ^ 2 = 2 := by
  have h1 := hV.stab 0 1
  rw [_root_.map_one] at h1
  rw [h1, show close ⟨0, 1⟩ = QOU.LinkCarrier.unknot from rfl, hV.unknot]
  have hi : (↑s⁻¹ : R) = -(s : R) ^ 3 := by
    linear_combination (↑s⁻¹ : R) * hs4 - (s : R) ^ 3 * Units.mul_inv s
  rw [hi]
  linear_combination ((s : R) ^ 2 - 2) * hs4

end QOU.LinkCarrier
