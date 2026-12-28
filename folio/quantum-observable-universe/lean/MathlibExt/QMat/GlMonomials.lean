import Mathlib.Algebra.BigOperators.Fin
import MathlibExt.QMat.GlCommute
import MathlibExt.QMat.MonomialBasis

/-!
# The generators of `U_q(𝔤𝔩)` on the ordered monomials

`qInt q q⁻¹ n = [n] = q^{n−1} + q^{n−3} + ⋯ + q^{1−n}`. Let `a = (i < i')` be a pair of neighbouring
rows and `X^m` the ordered monomial with exponents `m j i`. Then

* `rowOp_e_mon`: `E_a X^m = Σ_j [m_{i'j}] Π_{j' > j} q^{m_{ij'} − m_{i'j'}} X^{m + ε_ij − ε_{i'j}}`;
* `rowOp_f_mon`: `F_a X^m = Σ_j [m_{ij}] Π_{j' < j} q^{−(m_{ij'} − m_{i'j'})} X^{m − ε_ij +
  ε_{i'j}}`;
* `rowOp_d_mon`: `D_i X^m = Σ_j m_ij X^m`.

*Proof.* On a power of one entry this is the `q`-commutation of the two entries. The other entries
of the column have weight `0`. The coproduct gives the sum over the columns. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.4, (5.17)–(5.19).
-/

set_option autoImplicit false

namespace QMat

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

/-- The quantum integer `[n]`. -/
def qInt (q qi : R) (n : ℕ) : R := ∑ k ∈ Finset.range n, q ^ k * qi ^ (n - 1 - k)

theorem qInt_zero : qInt q qi 0 = 0 := rfl

theorem qInt_succ (n : ℕ) : qInt q qi (n + 1) = q * qInt q qi n + qi ^ n := by
  rw [qInt, Finset.sum_range_succ', qInt, Finset.mul_sum, pow_zero, one_mul]
  refine congrArg₂ (· + ·) (Finset.sum_congr rfl fun k hk => ?_) rfl
  have := Finset.mem_range.1 hk
  rw [show n + 1 - 1 - (k + 1) = n - 1 - k by omega, pow_succ']
  ring

/-! ### Powers of one entry -/

section Powers

variable (hq : q * qi = 1)

theorem X_col (hq : q * qi = 1) {i k : I} (h : i < k) (j : J) :
    X R q qi k j * X R q qi i j = q • (X R q qi i j * X R q qi k j) := by
  have h1 := congrArg (colAt R q qi I j) (cx_mul (R := R) hq h)
  simpa only [map_mul, map_smul, colAt_cx] using h1

theorem scale_X_pow (s : I → R) (i : I) (j : J) (n : ℕ) :
    scale J s (X R q qi i j ^ n) = s i ^ n • X R q qi i j ^ n := by
  rw [map_pow, scale_X, smul_pow]

theorem rowOp_e_pow_ne {a : Adj I} {l : I} (h : l ≠ a.1.2) (j : J) : ∀ n : ℕ,
    rowOp R J hq (.e a) (X R q qi l j ^ n) = 0
  | 0 => by rw [pow_zero]; exact rowOp_one hq (.e a)
  | n + 1 => by
    rw [pow_succ', rowOp_e_mul, rowOp_e_X, if_neg h, rowOp_e_pow_ne h j n, zero_mul, mul_zero,
      add_zero]

theorem rowOp_f_pow_ne {a : Adj I} {l : I} (h : l ≠ a.1.1) (j : J) : ∀ n : ℕ,
    rowOp R J hq (.f a) (X R q qi l j ^ n) = 0
  | 0 => by rw [pow_zero]; exact rowOp_one hq (.f a)
  | n + 1 => by
    rw [pow_succ', rowOp_f_mul, rowOp_f_X, if_neg h, rowOp_f_pow_ne h j n, zero_mul, mul_zero,
      add_zero]

/-- (5.29) -/
theorem rowOp_e_pow (a : Adj I) (j : J) : ∀ n : ℕ,
    rowOp R J hq (.e a) (X R q qi a.1.2 j ^ n) =
      qInt q qi n • (X R q qi a.1.1 j * X R q qi a.1.2 j ^ (n - 1))
  | 0 => by rw [pow_zero, qInt_zero, zero_smul]; exact rowOp_one hq (.e a)
  | n + 1 => by
    have hw : wt q qi a.1.2 a = qi := by rw [wt, if_neg a.2.1.ne', if_pos rfl]
    rw [pow_succ', rowOp_e_mul, rowOp_e_X, if_pos rfl, rowOp_e_pow a j n, gH_rowOp,
      AlgHom.toLinearMap_apply, scale_X_pow, hw, mul_smul_comm, mul_smul_comm, ← mul_assoc,
      X_col hq a.2.1, smul_mul_assoc, smul_smul, qInt_succ, add_smul, add_comm, mul_comm q,
      Nat.add_sub_cancel]
    cases n with
    | zero => simp only [qInt_zero, zero_mul, zero_smul]
    | succ n => rw [Nat.add_sub_cancel, mul_assoc, ← pow_succ']

/-- (5.30) -/
theorem rowOp_f_pow (a : Adj I) (j : J) : ∀ n : ℕ,
    rowOp R J hq (.f a) (X R q qi a.1.1 j ^ n) =
      qInt q qi n • (X R q qi a.1.1 j ^ (n - 1) * X R q qi a.1.2 j)
  | 0 => by rw [pow_zero, qInt_zero, zero_smul]; exact rowOp_one hq (.f a)
  | n + 1 => by
    have hw : wt qi q a.1.1 a = qi := by rw [wt, if_pos rfl]
    rw [pow_succ, rowOp_f_mul, rowOp_f_X, if_pos rfl, rowOp_f_pow a j n, gH'_rowOp,
      AlgHom.toLinearMap_apply, scale_X_pow, hw, smul_mul_assoc, smul_mul_assoc, mul_assoc,
      X_col hq a.2.1, mul_smul_comm, smul_smul, qInt_succ, add_smul, mul_comm q,
      Nat.add_sub_cancel]
    cases n with
    | zero => simp only [qInt_zero, zero_mul, zero_smul]
    | succ n => rw [Nat.add_sub_cancel, ← mul_assoc, ← pow_succ]

/-- (5.28) -/
theorem rowOp_d_pow (c i : I) (j : J) : ∀ n : ℕ, rowOp R J hq (.d c) (X R q qi i j ^ n) =
    (if i = c then (n : R) else 0) • X R q qi i j ^ n
  | 0 => by
    rw [pow_zero, Nat.cast_zero, ite_self, zero_smul]; exact rowOp_one hq (.d c)
  | n + 1 => by
    rw [pow_succ', rowOp_d_mul, rowOp_d_X, rowOp_d_pow c i j n]
    split_ifs
    · rw [mul_smul_comm, Nat.cast_succ, add_smul, one_smul, add_comm]
    · rw [zero_mul, zero_smul, mul_zero, zero_smul, add_zero]

end Powers

/-! ### One column -/

section Column

variable (hq : q * qi = 1)

variable (R q qi) in
/-- The product `Π_l X_lj^{m l}` over a list of rows. -/
noncomputable def lp (j : J) (L : List I) (m : I → ℕ) : Alg R q qi I J :=
  (L.map fun l => X R q qi l j ^ m l).prod

theorem lp_cons (j : J) (l : I) (L : List I) (m : I → ℕ) :
    lp R q qi j (l :: L) m = X R q qi l j ^ m l * lp R q qi j L m := by
  rw [lp, List.map_cons, List.prod_cons, lp]

theorem lp_congr (j : J) {L : List I} {m m' : I → ℕ} (h : ∀ l ∈ L, m l = m' l) :
    lp R q qi j L m = lp R q qi j L m' :=
  congrArg List.prod (List.map_congr_left fun l hl => by rw [h l hl])

/-- One unit moves from the exponent of `i'` to that of `i`. -/
def mv (i i' : I) (m : I → ℕ) (l : I) : ℕ := if l = i then m l + 1 else if l =
    i' then m l - 1 else m l

theorem lp_scale (s : I → R) (j : J) (m : I → ℕ) : ∀ L : List I,
    scale J s (lp R q qi j L m) = (L.map fun l => s l ^ m l).prod • lp R q qi j L m
  | [] => by rw [lp, List.map_nil, List.prod_nil, map_one, List.map_nil, List.prod_nil, one_smul]
  | l :: L => by
    rw [lp_cons, map_mul, scale_X_pow, lp_scale s j m L, List.map_cons, List.prod_cons,
      smul_mul_smul_comm]

theorem rowOp_e_lp_zero {a : Adj I} (j : J) (m : I → ℕ) : ∀ L : List I, a.1.2 ∉ L →
    rowOp R J hq (.e a) (lp R q qi j L m) = 0
  | [], _ => rowOp_one hq (.e a)
  | l :: L, h => by
    rw [lp_cons, rowOp_e_mul, rowOp_e_pow_ne hq (List.ne_of_not_mem_cons h).symm,
      rowOp_e_lp_zero j m L (List.not_mem_of_not_mem_cons h), zero_mul, mul_zero, add_zero]

theorem rowOp_f_lp_zero {a : Adj I} (j : J) (m : I → ℕ) : ∀ L : List I, a.1.1 ∉ L →
    rowOp R J hq (.f a) (lp R q qi j L m) = 0
  | [], _ => rowOp_one hq (.f a)
  | l :: L, h => by
    rw [lp_cons, rowOp_f_mul, rowOp_f_pow_ne hq (List.ne_of_not_mem_cons h).symm,
      rowOp_f_lp_zero j m L (List.not_mem_of_not_mem_cons h), zero_mul, mul_zero, add_zero]

/-- In an increasing list the neighbour of the first entry is the second entry. -/
theorem second_eq {a : Adj I} {L : List I} (hL : (a.1.1 :: L).Pairwise (· < ·)) (h : a.1.2 ∈ L) :
    ∃ L', L = a.1.2 :: L' := by
  cases L with
  | nil => exact absurd h List.not_mem_nil
  | cons b L =>
    obtain ⟨h1, h2⟩ := List.pairwise_cons.1 hL
    rcases List.mem_cons.1 h with h3 | h3
    · exact ⟨L, by rw [h3]⟩
    · exact absurd ((List.pairwise_cons.1 h2).1 _ h3) (a.2.2 (h1 b List.mem_cons_self))

theorem mv_fst (i i' : I) (m : I → ℕ) : mv i i' m i = m i + 1 := by rw [mv, if_pos rfl]

theorem mv_snd {i i' : I} (h : i' ≠ i) (m : I → ℕ) : mv i i' m i' = m i' - 1 := by
  rw [mv, if_neg h, if_pos rfl]

theorem mv_of_ne {i i' l : I} (h : l ≠ i) (h' : l ≠ i') (m : I → ℕ) : mv i i' m l = m l := by
  rw [mv, if_neg h, if_neg h']

/-- `E_a` on an ordered monomial of one column. -/
theorem rowOp_e_lp (a : Adj I) (j : J) (m : I → ℕ) : ∀ L : List I, L.Pairwise (· < ·) →
    a.1.1 ∈ L → a.1.2 ∈ L → rowOp R J hq (.e a) (lp R q qi j L m) =
      qInt q qi (m a.1.2) • lp R q qi j L (mv a.1.1 a.1.2 m)
  | [], _, h, _ => absurd h List.not_mem_nil
  | l :: L, hL, h1, h2 => by
    have hn := a.2.1.ne'
    obtain ⟨h3, h4⟩ := List.pairwise_cons.1 hL
    by_cases hl : l = a.1.1
    · subst hl
      obtain ⟨L', rfl⟩ := second_eq hL ((List.mem_cons.1 h2).resolve_left hn)
      obtain ⟨h5, _⟩ := List.pairwise_cons.1 h4
      have h6 : ∀ l ∈ L', l ≠ a.1.1 ∧ l ≠ a.1.2 := fun l hl =>
        ⟨(h3 l (List.mem_cons_of_mem _ hl)).ne', (h5 l hl).ne'⟩
      have h7 : (L'.map fun l => wt q qi l a ^ m l).prod = 1 := by
        refine List.prod_eq_one fun x hx => ?_
        obtain ⟨l, hl, rfl⟩ := List.mem_map.1 hx
        rw [wt, if_neg (h6 l hl).1, if_neg (h6 l hl).2, one_pow]
      rw [lp_cons, lp_cons, rowOp_e_mul, rowOp_e_pow_ne hq hn.symm, zero_mul, zero_add,
        rowOp_e_mul, rowOp_e_pow, rowOp_e_lp_zero hq j m L' fun h => (h6 _ h).2 rfl, mul_zero,
        add_zero, gH_rowOp, AlgHom.toLinearMap_apply, lp_scale, h7, one_smul, smul_mul_assoc,
        mul_smul_comm, lp_cons, lp_cons, mv_fst, mv_snd hn,
        lp_congr j fun l hl => mv_of_ne (h6 l hl).1 (h6 l hl).2 m, pow_succ]
      simp only [mul_assoc]
    · have h1' := (List.mem_cons.1 h1).resolve_left (Ne.symm hl)
      have hl' : l ≠ a.1.2 := ((h3 _ h1').trans a.2.1).ne
      rw [lp_cons, rowOp_e_mul, rowOp_e_pow_ne hq hl', zero_mul, zero_add,
        rowOp_e_lp a j m L h4 h1' ((List.mem_cons.1 h2).resolve_left (Ne.symm hl')), lp_cons,
        mul_smul_comm, mv_of_ne hl hl']

/-- `F_a` on an ordered monomial of one column. -/
theorem rowOp_f_lp (a : Adj I) (j : J) (m : I → ℕ) : ∀ L : List I, L.Pairwise (· < ·) →
    a.1.1 ∈ L → a.1.2 ∈ L → rowOp R J hq (.f a) (lp R q qi j L m) =
      qInt q qi (m a.1.1) • lp R q qi j L (mv a.1.2 a.1.1 m)
  | [], _, h, _ => absurd h List.not_mem_nil
  | l :: L, hL, h1, h2 => by
    have hn := a.2.1.ne'
    obtain ⟨h3, h4⟩ := List.pairwise_cons.1 hL
    by_cases hl : l = a.1.1
    · subst hl
      obtain ⟨L', rfl⟩ := second_eq hL ((List.mem_cons.1 h2).resolve_left hn)
      obtain ⟨h5, _⟩ := List.pairwise_cons.1 h4
      have h6 : ∀ l ∈ L', l ≠ a.1.1 ∧ l ≠ a.1.2 := fun l hl =>
        ⟨(h3 l (List.mem_cons_of_mem _ hl)).ne', (h5 l hl).ne'⟩
      have h8 : a.1.1 ∉ a.1.2 :: L' := fun h => lt_irrefl _ (h3 _ h)
      rw [lp_cons, rowOp_f_mul, rowOp_f_pow, rowOp_f_lp_zero hq j m _ h8, mul_zero, add_zero,
        lp_cons, lp_cons, lp_cons, mv_fst, mv_snd hn.symm,
        lp_congr j fun l hl => mv_of_ne (h6 l hl).2 (h6 l hl).1 m, pow_succ', smul_mul_assoc]
      simp only [mul_assoc]
    · have h1' := (List.mem_cons.1 h1).resolve_left (Ne.symm hl)
      have hl' : l ≠ a.1.2 := ((h3 _ h1').trans a.2.1).ne
      have hw : wt qi q l a = 1 := by rw [wt, if_neg hl, if_neg hl']
      rw [lp_cons, rowOp_f_mul, rowOp_f_pow_ne hq hl, zero_mul, zero_add, gH'_rowOp,
        AlgHom.toLinearMap_apply, scale_X_pow, hw, one_pow, one_smul,
        rowOp_f_lp a j m L h4 h1' ((List.mem_cons.1 h2).resolve_left (Ne.symm hl')), lp_cons,
        mul_smul_comm, mv_of_ne hl' hl]

/-- `D_c` on an ordered monomial of one column. -/
theorem rowOp_d_lp (c : I) (j : J) (m : I → ℕ) : ∀ L : List I, L.Nodup →
    rowOp R J hq (.d c) (lp R q qi j L m) = (if c ∈ L then (m c : R) else 0) • lp R q qi j L m
  | [], _ => by
    rw [if_neg List.not_mem_nil, zero_smul]; exact rowOp_one hq (.d c)
  | l :: L, h => by
    obtain ⟨h1, h2⟩ := List.nodup_cons.1 h
    rw [lp_cons, rowOp_d_mul, rowOp_d_pow, rowOp_d_lp c j m L h2, smul_mul_assoc, mul_smul_comm,
      ← add_smul]
    congr 1
    by_cases hc : l = c
    · subst hc
      rw [if_pos rfl, if_neg h1, if_pos List.mem_cons_self, add_zero]
    · rw [if_neg hc, zero_add]
      simp only [List.mem_cons, Ne.symm hc, false_or]

end Column

/-! ### All columns -/

section Columns

variable (hq : q * qi = 1)

variable (R q qi) in
/-- The product `Π_j Π_l X_lj^{m j l}` over a list of columns and a list of rows. -/
noncomputable def cp (L : List I) (M : List J) (m : J → I → ℕ) : Alg R q qi I J :=
  (M.map fun j => lp R q qi j L (m j)).prod

theorem cp_cons (L : List I) (j : J) (M : List J) (m : J → I → ℕ) :
    cp R q qi L (j :: M) m = lp R q qi j L (m j) * cp R q qi L M m := by
  rw [cp, List.map_cons, List.prod_cons, cp]

theorem cp_congr (L : List I) {M : List J} {m m' : J → I → ℕ} (h : ∀ j ∈ M, m j = m' j) :
    cp R q qi L M m = cp R q qi L M m' :=
  congrArg List.prod (List.map_congr_left fun j hj => by rw [h j hj])

/-- The factor of `H_a` on an ordered monomial of one column. -/
theorem weight_lp {q qi : R} (a : Adj I) (m : I → ℕ) : ∀ L : List I, L.Pairwise (· < ·) →
    a.1.1 ∈ L → a.1.2 ∈ L →
      (L.map fun l => wt q qi l a ^ m l).prod = q ^ m a.1.1 * qi ^ m a.1.2
  | [], _, h, _ => absurd h List.not_mem_nil
  | l :: L, hL, h1, h2 => by
    have hn := a.2.1.ne'
    obtain ⟨h3, h4⟩ := List.pairwise_cons.1 hL
    by_cases hl : l = a.1.1
    · subst hl
      obtain ⟨L', rfl⟩ := second_eq hL ((List.mem_cons.1 h2).resolve_left hn)
      obtain ⟨h5, _⟩ := List.pairwise_cons.1 h4
      have h7 : (L'.map fun l => wt q qi l a ^ m l).prod = 1 := by
        refine List.prod_eq_one fun x hx => ?_
        obtain ⟨l, hl, rfl⟩ := List.mem_map.1 hx
        rw [wt, if_neg (h3 l (List.mem_cons_of_mem _ hl)).ne', if_neg (h5 l hl).ne', one_pow]
      rw [List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, h7, mul_one, wt, if_pos rfl,
        wt, if_neg hn, if_pos rfl]
    · have h1' := (List.mem_cons.1 h1).resolve_left (Ne.symm hl)
      have hl' : l ≠ a.1.2 := ((h3 _ h1').trans a.2.1).ne
      rw [List.map_cons, List.prod_cons, wt, if_neg hl, if_neg hl', one_pow, one_mul,
        weight_lp a m L h4 h1' ((List.mem_cons.1 h2).resolve_left (Ne.symm hl'))]

theorem cp_scale (a : Adj I) {L : List I} (hL : L.Pairwise (· < ·)) (h1 : a.1.1 ∈ L)
    (h2 : a.1.2 ∈ L) (r r' : R) (m : J → I → ℕ) : ∀ M : List J,
    scale J (fun i => wt r r' i a) (cp R q qi L M m) =
      (M.map fun j => r ^ m j a.1.1 * r' ^ m j a.1.2).prod • cp R q qi L M m
  | [] => by rw [cp, List.map_nil, List.prod_nil, map_one, List.map_nil, List.prod_nil, one_smul]
  | j :: M => by
    rw [cp_cons, map_mul, lp_scale, weight_lp a (m j) L hL h1 h2, cp_scale a hL h1 h2 r r' m M,
      List.map_cons, List.prod_cons, smul_mul_smul_comm]

/-- `E_a` on an ordered monomial, as a recursion over the columns. -/
theorem rowOp_e_cp (a : Adj I) {L : List I} (hL : L.Pairwise (· < ·)) (h1 : a.1.1 ∈ L)
    (h2 : a.1.2 ∈ L) (m : J → I → ℕ) : ∀ M : List J, M.Pairwise (· < ·) →
    rowOp R J hq (.e a) (cp R q qi L M m) = (M.map fun j =>
      (qInt q qi (m j a.1.2) *
        ((M.filter (j < ·)).map fun j' => q ^ m j' a.1.1 * qi ^ m j' a.1.2).prod) •
        cp R q qi L M (Function.update m j (mv a.1.1 a.1.2 (m j)))).sum
  | [], _ => by rw [cp, List.map_nil, List.prod_nil]; exact rowOp_one hq (.e a)
  | j :: M, hM => by
    obtain ⟨h3, h4⟩ := List.pairwise_cons.1 hM
    have h5 : j ∉ M := fun h => lt_irrefl _ (h3 _ h)
    have h6 : (j :: M).filter (j < ·) = M := by
      rw [List.filter_cons_of_neg (by simp)]
      exact List.filter_eq_self.2 fun x hx => by simpa using h3 x hx
    rw [cp_cons, rowOp_e_mul, rowOp_e_lp hq a j (m j) L hL h1 h2, gH_rowOp,
      AlgHom.toLinearMap_apply, cp_scale a hL h1 h2, rowOp_e_cp a hL h1 h2 m M h4, List.map_cons,
      List.sum_cons, h6]
    congr 1
    · rw [cp_cons, Function.update_self, smul_mul_smul_comm]
      congr 2
      exact cp_congr L fun j' hj' => (Function.update_of_ne (ne_of_mem_of_not_mem hj' h5) _ _).symm
    · rw [← List.sum_map_mul_left]
      refine congrArg List.sum (List.map_congr_left fun j' hj' => ?_)
      have h7 : (j :: M).filter (j' < ·) = M.filter (j' < ·) :=
        List.filter_cons_of_neg (by simpa using (h3 j' hj').le)
      rw [h7, mul_smul_comm, cp_cons, Function.update_of_ne (ne_of_mem_of_not_mem hj' h5).symm]

/-- `F_a` on an ordered monomial, as a recursion over the columns. -/
theorem rowOp_f_cp (a : Adj I) {L : List I} (hL : L.Pairwise (· < ·)) (h1 : a.1.1 ∈ L)
    (h2 : a.1.2 ∈ L) (m : J → I → ℕ) : ∀ M : List J, M.Pairwise (· < ·) →
    rowOp R J hq (.f a) (cp R q qi L M m) = (M.map fun j =>
      (qInt q qi (m j a.1.1) *
        ((M.filter (· < j)).map fun j' => qi ^ m j' a.1.1 * q ^ m j' a.1.2).prod) •
        cp R q qi L M (Function.update m j (mv a.1.2 a.1.1 (m j)))).sum
  | [], _ => by rw [cp, List.map_nil, List.prod_nil]; exact rowOp_one hq (.f a)
  | j :: M, hM => by
    obtain ⟨h3, h4⟩ := List.pairwise_cons.1 hM
    have h5 : j ∉ M := fun h => lt_irrefl _ (h3 _ h)
    have h6 : (j :: M).filter (· < j) = [] := List.filter_eq_nil_iff.2 fun x hx => by
      rcases List.mem_cons.1 hx with rfl | hx
      · simp
      · simpa using (h3 x hx).le
    rw [cp_cons, rowOp_f_mul, rowOp_f_lp hq a j (m j) L hL h1 h2, gH'_rowOp,
      AlgHom.toLinearMap_apply, lp_scale, weight_lp a (m j) L hL h1 h2,
      rowOp_f_cp a hL h1 h2 m M h4, List.map_cons, List.sum_cons, h6]
    congr 1
    · rw [cp_cons, Function.update_self, List.map_nil, List.prod_nil, mul_one, smul_mul_assoc]
      congr 2
      exact cp_congr L fun j' hj' => (Function.update_of_ne (ne_of_mem_of_not_mem hj' h5) _ _).symm
    · rw [← List.sum_map_mul_left]
      refine congrArg List.sum (List.map_congr_left fun j' hj' => ?_)
      have h7 : (j :: M).filter (· < j') = j :: M.filter (· < j') :=
        List.filter_cons_of_pos (by simpa using h3 j' hj')
      rw [h7, List.map_cons, List.prod_cons, smul_mul_smul_comm, cp_cons,
        Function.update_of_ne (ne_of_mem_of_not_mem hj' h5).symm]
      congr 1; ring

theorem rowOp_d_cp (c : I) {L : List I} (hL : L.Nodup) (h1 : c ∈ L) (m : J → I → ℕ) :
    ∀ M : List J, rowOp R J hq (.d c) (cp R q qi L M m) =
      (M.map fun j => (m j c : R)).sum • cp R q qi L M m
  | [] => by
    rw [cp, List.map_nil, List.prod_nil, List.map_nil, List.sum_nil, zero_smul]
    exact rowOp_one hq (.d c)
  | j :: M => by
    rw [cp_cons, rowOp_d_mul, rowOp_d_lp hq c j (m j) L hL, if_pos h1, rowOp_d_cp c hL h1 m M,
      List.map_cons, List.sum_cons, add_smul, smul_mul_assoc, mul_smul_comm]

end Columns

end QMat
