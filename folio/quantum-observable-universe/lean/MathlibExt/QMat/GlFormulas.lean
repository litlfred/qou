import MathlibExt.QMat.GlMonomials

/-!
# The action of `U_q(𝔤𝔩_k)` and `U_q(𝔤𝔩_n)` on the basis of ordered monomials

* `mon_eq_rows`: the ordered monomial `X^m` can also be ordered by rows.
* `rowAct_d_mon`, `rowAct_e_mon`, `rowAct_f_mon`, `rowAct_k_mon`: the formulas for the rows.
* `colAct_d_mon`, `colAct_e_mon`, `colAct_f_mon`, `colAct_k_mon`: the formulas for the columns.

`shift m i j i' j'` is `m + ε_ij − ε_{i'j'}`. A term with `m_{i'j'} = 0` has the coefficient `[0] =
0`.

*Proof.* Two entries commute if one is below and to the left of the other. So a product over the
columns of products over the rows can be sorted by rows. The transposition maps `X^m` to `X^{mᵗ}`,
and the formulas for the columns follow from those for the rows. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.4, (5.17)–(5.22).
-/

set_option autoImplicit false

namespace QMat

open QStep (qIntSym)

/-! ### Products over rows and columns -/

section Lists

variable {A I J : Type*} [Monoid A] [LinearOrder I] [LinearOrder J]

theorem prod_mul_list (f g : I → A) : ∀ L : List I, L.Pairwise (· < ·) →
    (∀ i i', i < i' → Commute (f i') (g i)) →
      (L.map fun i => f i * g i).prod = (L.map f).prod * (L.map g).prod
  | [], _, _ => by simp
  | i :: L, hL, h => by
    obtain ⟨h1, h2⟩ := List.pairwise_cons.1 hL
    have h3 : Commute (L.map f).prod (g i) := by
      refine (Commute.list_prod_right _ _ fun x hx => ?_).symm
      obtain ⟨l, hl, rfl⟩ := List.mem_map.1 hx
      exact (h i l (h1 l hl)).symm
    simp only [List.map_cons, List.prod_cons]
    rw [prod_mul_list f g L h2 h, mul_assoc, mul_assoc, ← mul_assoc (g i), ← h3.eq, mul_assoc]

/-- If each entry commutes with the entries above it and to the right, the product over the columns
is the product over the rows. -/
theorem prod_list_comm (f : I → J → A) (h : ∀ i i' j j', i < i' → j < j' →
    Commute (f i' j) (f i j'))
    (L : List I) (hL : L.Pairwise (· < ·)) : ∀ M : List J, M.Pairwise (· < ·) →
      (M.map fun j => (L.map fun i => f i j).prod).prod =
        (L.map fun i => (M.map fun j => f i j).prod).prod
  | [], _ => by simp
  | j :: M, hM => by
    obtain ⟨h1, h2⟩ := List.pairwise_cons.1 hM
    rw [List.map_cons, List.prod_cons, prod_list_comm f h L hL M h2]
    simp only [List.map_cons, List.prod_cons]
    refine (prod_mul_list _ _ L hL fun i i' hi => Commute.list_prod_right _ _ fun x hx => ?_).symm
    obtain ⟨j', hj', rfl⟩ := List.mem_map.1 hx
    exact h i i' j j' hi (h1 j' hj')

omit [LinearOrder I] in
theorem prod_map_filter (p : I → Prop) [DecidablePred p] (f : I → A) : ∀ L : List I,
    ((L.filter p).map f).prod = (L.map fun i => if p i then f i else 1).prod
  | [] => rfl
  | i :: L => by
    rw [List.map_cons, List.prod_cons, ← prod_map_filter p f L]
    by_cases h : p i
    · rw [List.filter_cons_of_pos (by simpa using h), if_pos h, List.map_cons, List.prod_cons]
    · rw [List.filter_cons_of_neg (by simpa using h), if_neg h, one_mul]

end Lists

theorem finRange_lt (n : ℕ) : (List.finRange n).Pairwise (· < ·) := List.pairwise_lt_finRange n

variable {R : Type*} [CommRing R] {q qi : R} {k n : ℕ}

theorem prod_filter_finRange (p : Fin n → Prop) [DecidablePred p] (f : Fin n → R) :
    (((List.finRange n).filter p).map f).prod = ∏ j with p j, f j := by
  rw [prod_map_filter, Finset.prod_filter, Fin.prod_univ_def]

theorem mon_eq_cp (m : Fin n → Fin k → ℕ) : mon m =
    cp R q qi (List.finRange k) (List.finRange n) m := by
  simp only [mon, cp, lp, List.ofFn_eq_map]

/-- **The ordered monomial, ordered by rows.** -/
theorem mon_eq_rows (hq : q * qi = 1) (m : Fin n → Fin k → ℕ) : mon m =
    (List.ofFn fun i => (List.ofFn fun j => X R q qi i j ^ m j i).prod).prod := by
  simp only [mon, List.ofFn_eq_map]
  refine prod_list_comm (fun i j => X R q qi i j ^ m j i) (fun i i' j j' hi hj => ?_) _
    (finRange_lt k) _ (finRange_lt n)
  have h : Commute (X R q qi i' j) (X R q qi i j') :=
    (((isQMat_iff hq).1 isQMat_X).1 i i' j' j hi hj).symm
  exact h.pow_pow _ _

/-- The transposition maps `X^m` to `X^{mᵗ}`. -/
theorem transpose_mon (hq : q * qi = 1) (m : Fin n → Fin k → ℕ) :
    transpose R q qi (Fin k) (Fin n) hq (mon m) = mon fun i j => m j i := by
  rw [mon_eq_rows hq, map_list_prod, List.map_ofFn, mon]
  refine congrArg List.prod (congrArg List.ofFn (funext fun i => ?_))
  rw [Function.comp_apply, map_list_prod, List.map_ofFn]
  refine congrArg List.prod (congrArg List.ofFn (funext fun j => ?_))
  rw [Function.comp_apply, map_pow, transpose_X]

/-- `m + ε_ij − ε_{i'j'}`. -/
def shift (m : Fin n → Fin k → ℕ) (i : Fin k) (j : Fin n) (i' : Fin k) (j' : Fin n) :
    Fin n → Fin k → ℕ := fun b a =>
  if a = i ∧ b = j then m b a + 1 else if a = i' ∧ b = j' then m b a - 1 else m b a

theorem update_mv (m : Fin n → Fin k → ℕ) (i i' : Fin k) (j : Fin n) :
    Function.update m j (mv i i' (m j)) = shift m i j i' j := by
  funext b a
  by_cases h : b = j
  · subst h; simp [shift, mv]
  · rw [Function.update_of_ne h]; simp [shift, h]

theorem shift_transpose (m : Fin n → Fin k → ℕ) (i i' : Fin k) (j j' : Fin n) :
    (fun b a => shift (fun a b => m b a) j i j' i' a b) = shift m i j i' j' := by
  funext b a
  simp only [shift, and_comm]

variable (hq : q * qi = 1)

/-- (5.17) -/
theorem rowAct_d_mon (i : Fin k) (m : Fin n → Fin k → ℕ) :
    rowAct _ _ hq (UqGl.gen q qi (.d i)) (mon m) = (∑ j, (m j i : R)) • mon m := by
  rw [rowAct_gen, mon_eq_cp, rowOp_d_cp hq i (List.nodup_finRange k) (List.mem_finRange i),
    Fin.sum_univ_def]

theorem prod_ite_smul {A : Type*} [Ring A] [Algebra R A] (c : R) (i : Fin k) (e : Fin k → ℕ)
    (x : Fin k → A) : (List.ofFn fun l => ((if l = i then c else 1) • x l) ^ e l).prod =
      c ^ e i • (List.ofFn fun l => x l ^ e l).prod := by
  have h : ∀ L : List (Fin k), L.Nodup →
      (L.map fun l => ((if l = i then c else 1) • x l) ^ e l).prod =
        (if i ∈ L then c ^ e i else 1) • (L.map fun l => x l ^ e l).prod := by
    intro L
    induction L with
    | nil => intro _; simp
    | cons l L ih =>
      intro hL
      obtain ⟨h1, h2⟩ := List.nodup_cons.1 hL
      rw [List.map_cons, List.prod_cons, ih h2, List.map_cons, List.prod_cons, smul_pow,
        smul_mul_smul_comm]
      congr 1
      by_cases hl : l = i
      · subst hl; simp [h1]
      · simp [hl, Ne.symm hl]
  rw [List.ofFn_eq_map, List.ofFn_eq_map, h _ (List.nodup_finRange k), if_pos (List.mem_finRange i)]

theorem prod_smul_ofFn {A : Type*} [Ring A] [Algebra R A] : ∀ {n : ℕ} (c : Fin n → R)
    (x : Fin n → A), (List.ofFn fun j => c j • x j).prod = (∏ j, c j) • (List.ofFn x).prod
  | 0, _, _ => by simp
  | n + 1, c, x => by
    rw [List.ofFn_succ, List.prod_cons, prod_smul_ofFn, Fin.prod_univ_succ, List.ofFn_succ,
      List.prod_cons, smul_mul_smul_comm]

/-- `K_i = q^{D_i}` on the ordered monomials. -/
theorem rowAct_k_mon (i : Fin k) (m : Fin n → Fin k → ℕ) :
    rowAct _ _ hq (UqGl.gen q qi (.k i)) (mon m) = q ^ (∑ j, m j i) • mon m := by
  rw [rowAct_gen]
  change scale (Fin n) (fun l => if l = i then q else 1) (mon m) = _
  rw [mon, map_list_prod, List.map_ofFn, ← Finset.prod_pow_eq_pow_sum, ← prod_smul_ofFn]
  refine congrArg List.prod (congrArg List.ofFn (funext fun j => ?_))
  rw [Function.comp_apply, map_list_prod, List.map_ofFn, ← prod_ite_smul]
  refine congrArg List.prod (congrArg List.ofFn (funext fun l => ?_))
  rw [Function.comp_apply, map_pow, scale_X]

/-- (5.18) -/
theorem rowAct_e_mon (a : Adj (Fin k)) (m : Fin n → Fin k → ℕ) :
    rowAct _ _ hq (UqGl.gen q qi (.e a)) (mon m) =
      ∑ j, (qIntSym q qi (m j a.1.2) * ∏ j' with j < j', q ^ m j' a.1.1 * qi ^ m j' a.1.2) •
        mon (shift m a.1.1 j a.1.2 j) := by
  rw [rowAct_gen, mon_eq_cp, rowOp_e_cp hq a (finRange_lt k) (List.mem_finRange _)
    (List.mem_finRange _) m _ (finRange_lt n), Fin.sum_univ_def]
  simp only [update_mv, prod_filter_finRange, mon_eq_cp]

/-- (5.19) -/
theorem rowAct_f_mon (a : Adj (Fin k)) (m : Fin n → Fin k → ℕ) :
    rowAct _ _ hq (UqGl.gen q qi (.f a)) (mon m) =
      ∑ j, (qIntSym q qi (m j a.1.1) * ∏ j' with j' < j, qi ^ m j' a.1.1 * q ^ m j' a.1.2) •
        mon (shift m a.1.2 j a.1.1 j) := by
  rw [rowAct_gen, mon_eq_cp, rowOp_f_cp hq a (finRange_lt k) (List.mem_finRange _)
    (List.mem_finRange _) m _ (finRange_lt n), Fin.sum_univ_def]
  simp only [update_mv, prod_filter_finRange, mon_eq_cp]

theorem colAct_mon (u : UqGl R q qi (Fin n)) (m : Fin n → Fin k → ℕ) :
    colAct _ _ hq u (mon m) = (transpose R q qi (Fin k) (Fin n) hq).symm
      (rowAct _ _ hq u (mon fun i j => m j i)) := by
  rw [colAct_apply, transpose_mon]

theorem transpose_symm_mon (m : Fin k → Fin n → ℕ) :
    (transpose R q qi (Fin k) (Fin n) hq).symm (mon m) = mon fun j i => m i j := by
  rw [AlgEquiv.symm_apply_eq, transpose_mon]

/-- (5.20) -/
theorem colAct_d_mon (j : Fin n) (m : Fin n → Fin k → ℕ) :
    colAct _ _ hq (UqGl.gen q qi (.d j)) (mon m) = (∑ i, (m j i : R)) • mon m := by
  rw [colAct_mon, rowAct_d_mon, map_smul, transpose_symm_mon]

/-- `K_j = q^{D_j}` on the ordered monomials. -/
theorem colAct_k_mon (j : Fin n) (m : Fin n → Fin k → ℕ) :
    colAct _ _ hq (UqGl.gen q qi (.k j)) (mon m) = q ^ (∑ i, m j i) • mon m := by
  rw [colAct_mon, rowAct_k_mon, map_smul, transpose_symm_mon]

/-- (5.21) -/
theorem colAct_e_mon (b : Adj (Fin n)) (m : Fin n → Fin k → ℕ) :
    colAct _ _ hq (UqGl.gen q qi (.e b)) (mon m) =
      ∑ i, (qIntSym q qi (m b.1.2 i) * ∏ i' with i < i', q ^ m b.1.1 i' * qi ^ m b.1.2 i') •
        mon (shift m i b.1.1 i b.1.2) := by
  rw [colAct_mon, rowAct_e_mon, map_sum]
  simp only [map_smul, transpose_symm_mon, shift_transpose]

/-- (5.22) -/
theorem colAct_f_mon (b : Adj (Fin n)) (m : Fin n → Fin k → ℕ) :
    colAct _ _ hq (UqGl.gen q qi (.f b)) (mon m) =
      ∑ i, (qIntSym q qi (m b.1.1 i) * ∏ i' with i' < i, qi ^ m b.1.1 i' * q ^ m b.1.2 i') •
        mon (shift m i b.1.2 i b.1.1) := by
  rw [colAct_mon, rowAct_f_mon, map_sum]
  simp only [map_smul, transpose_symm_mon, shift_transpose]

end QMat
