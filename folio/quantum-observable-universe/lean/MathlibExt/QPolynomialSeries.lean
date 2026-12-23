/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LatticePolytopeQReciprocity

/-!
# Generating series of the values of a polynomial at the `q`-integers

Let `q` be a unit of a commutative domain and `L(x) = Σⱼ cⱼ ((q - 1) x + 1)ʲ`, over a finite set `J`
of exponents. Then `L([n]) = Σⱼ cⱼ q^(j n)` for every integer `n`, and the series
`F = Σ_{n ≥ 0} L([n]) tⁿ` is a rational function of `t`. Over `ℚ(q)` every polynomial has this form
(`exists_expansion`). These are the facts about series in Chapoton, arXiv 1301.1844.

* `series_mul_den`: `F ∏ⱼ (1 - qʲ t) = N`, where `N = Σⱼ cⱼ ∏_{i ≠ j} (1 - qⁱ t)`.
* `eval_den_eq_zero`: if `cⱼ ≠ 0`, then `1 - qʲ t` divides every denominator of `F`.
* `two_sided` (Lemma 2.6): `Σ_{n < 0} L([n]) tⁿ` is the rational function `-F`.
* `eval_one_numerator` (Proposition 4.5): the value of `(1 - t) F` at `t = 1` is `L(1 / (1 - q))`.
* `leading_coeff` (the main step of Proposition 4.9): `[d]!` times the coefficient of `x^d` in `L`
  is `q^(d (d + 1) / 2) N(q^(-d))`, for `J = {0, …, d}`.
* `shift` (Lemma 4.8): the polynomial `L(1 + q x)` has the values `L([n + 1])`.
-/

set_option autoImplicit false

namespace MathlibExt.QPolynomialSeries

open Finset Polynomial PPartitionLinearExtension OrderPolytopeQEhrhart QEhrhartPolynomial
  LatticePolytopeQReciprocity

variable {R : Type*} [CommRing R]

/-- `Σⱼ cⱼ ((q - 1) x + 1)ʲ`. -/
noncomputable def expPoly (q : Rˣ) (J : Finset ℕ) (c : ℕ → R) : R[X] :=
  ∑ j ∈ J, C (c j) * (C ((q : R) - 1) * X + 1) ^ j

/-- `Σⱼ cⱼ q^(j n)`. -/
def expSum (q : Rˣ) (J : Finset ℕ) (c : ℕ → R) (n : ℤ) : R :=
  ∑ j ∈ J, c j * ((q ^ ((j : ℤ) * n) : Rˣ) : R)

/-- `∏ⱼ (1 - qʲ t)`. -/
noncomputable def den (q : Rˣ) (J : Finset ℕ) : R[X] := ∏ j ∈ J, (1 - C ((q : R) ^ j) * X)

/-- `Σⱼ cⱼ ∏_{i ≠ j} (1 - qⁱ t)`. -/
noncomputable def num (q : Rˣ) (J : Finset ℕ) (c : ℕ → R) : R[X] :=
  ∑ j ∈ J, C (c j) * den q (J.erase j)

theorem eval_expPoly (q : Rˣ) (J : Finset ℕ) (c : ℕ → R) (n : ℤ) :
    (expPoly q J c).eval (qz q n) = expSum q J c n := by
  rw [expPoly, eval_finset_sum, expSum]
  refine sum_congr rfl fun j _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_add, eval_mul, eval_C, eval_X, eval_one,
    sub_one_mul_qz_int, ← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul, mul_comm n]

/-- **Rationality.** The series of the values is `N / ∏ⱼ (1 - qʲ t)`. -/
theorem series_mul_den (q : Rˣ) (J : Finset ℕ) (c : ℕ → R) :
    (PowerSeries.mk fun n : ℕ => expSum q J c n) * (den q J : PowerSeries R) =
      (num q J c : PowerSeries R) := by
  have h1 : (PowerSeries.mk fun n : ℕ => expSum q J c n) =
      ∑ j ∈ J, PowerSeries.C (c j) * PowerSeries.mk fun n : ℕ => ((q : R) ^ j) ^ n := by
    ext n
    rw [PowerSeries.coeff_mk, map_sum, expSum]
    refine sum_congr rfl fun j _ => ?_
    rw [PowerSeries.coeff_C_mul, PowerSeries.coeff_mk, ← pow_mul, ← Units.val_pow_eq_pow_val,
      ← zpow_natCast]
    push_cast; rfl
  have h2 : ∀ a : R, (PowerSeries.mk fun n : ℕ => a ^ n) *
      ((1 - C a * X : R[X]) : PowerSeries R) = 1 := fun a => by
    ext n
    rw [Polynomial.coe_sub, Polynomial.coe_mul, Polynomial.coe_C, Polynomial.coe_X,
      Polynomial.coe_one, mul_sub, mul_one, ← mul_assoc, map_sub]
    cases n with
    | zero => simp
    | succ n => simp [PowerSeries.coeff_succ_mul_X, pow_succ, PowerSeries.coeff_one]
  have h3 : ((num q J c : R[X]) : PowerSeries R) =
      ∑ j ∈ J, PowerSeries.C (c j) * ((den q (J.erase j) : R[X]) : PowerSeries R) := by
    rw [num, ← Polynomial.coeToPowerSeries.ringHom_apply, map_sum]
    exact sum_congr rfl fun j _ => by rw [map_mul]; simp
  rw [h1, h3, sum_mul]
  refine sum_congr rfl fun j hj => ?_
  rw [den, ← mul_prod_erase J _ hj, Polynomial.coe_mul, mul_assoc, ← mul_assoc (PowerSeries.mk _),
    h2, one_mul]
  rfl

theorem natDegree_den_le (q : Rˣ) (J : Finset ℕ) : (den q J).natDegree ≤ J.card := by
  refine (natDegree_prod_le _ _).trans ((sum_le_card_nsmul _ _ 1 fun j _ => ?_).trans (by simp))
  rw [sub_eq_neg_add, ← neg_mul, ← C_neg, ← C_1]; exact natDegree_linear_le

theorem natDegree_num_lt (q : Rˣ) {J : Finset ℕ} (hJ : J.Nonempty) (c : ℕ → R) :
    (num q J c).natDegree < J.card := by
  refine lt_of_le_of_lt (natDegree_sum_le_of_forall_le (n := J.card - 1) _ _ fun j hj => ?_)
    (Nat.sub_lt (card_pos.2 hJ) one_pos)
  exact (natDegree_C_mul_le _ _).trans ((natDegree_den_le q _).trans (card_erase_of_mem hj).le)

theorem eval_den (q : Rˣ) (J : Finset ℕ) (k : ℤ) :
    (den q J).eval ((q ^ k : Rˣ) : R) = ∏ j ∈ J, (1 - ((q ^ ((j : ℤ) + k) : Rˣ) : R)) := by
  rw [den, eval_prod]
  refine prod_congr rfl fun j _ => ?_
  rw [eval_sub, eval_one, eval_mul, eval_C, eval_X, zpow_add, Units.val_mul, zpow_natCast,
    Units.val_pow_eq_pow_val]

/-- The value of the numerator at `t = q^(-j)`. -/
theorem eval_num (q : Rˣ) {J : Finset ℕ} (c : ℕ → R) {j : ℕ} (hj : j ∈ J) :
    (num q J c).eval ((q ^ (-(j : ℤ)) : Rˣ) : R) =
      c j * ∏ i ∈ J.erase j, (1 - ((q ^ ((i : ℤ) - j) : Rˣ) : R)) := by
  rw [num, eval_finset_sum, sum_eq_single_of_mem j hj fun i _ hij => ?_]
  · rw [eval_mul, eval_C, eval_den]; rfl
  · rw [eval_mul, eval_den, prod_eq_zero (mem_erase.2 ⟨hij.symm, hj⟩), mul_zero]
    rw [add_neg_cancel, zpow_zero, Units.val_one, sub_self]

theorem prod_ne_zero [IsDomain R] {q : Rˣ} (hq : ∀ k : ℤ, k ≠ 0 → q ^ k ≠ 1) (J : Finset ℕ)
    (j : ℕ) : ∏ i ∈ J.erase j, (1 - ((q ^ ((i : ℤ) - j) : Rˣ) : R)) ≠ 0 :=
  prod_ne_zero_iff.2 fun i hi h => hq ((i : ℤ) - j)
    (sub_ne_zero.2 (by exact_mod_cast (mem_erase.1 hi).1))
    (Units.ext (by rw [Units.val_one]; exact (sub_eq_zero.1 h).symm))

/-- **The poles are where they should be.** If `cⱼ ≠ 0`, every denominator of the series vanishes at
`t = q^(-j)`. -/
theorem eval_den_eq_zero [IsDomain R] {q : Rˣ} (hq : ∀ k : ℤ, k ≠ 0 → q ^ k ≠ 1) {J : Finset ℕ}
    {c : ℕ → R} {j : ℕ} (hj : j ∈ J) (hc : c j ≠ 0) {D N : R[X]}
    (h : (PowerSeries.mk fun n : ℕ => expSum q J c n) * (D : PowerSeries R) =
      (N : PowerSeries R)) : D.eval ((q ^ (-(j : ℤ)) : Rˣ) : R) = 0 := by
  have h1 : num q J c * D = N * den q J := by
    refine Polynomial.coe_injective R ?_
    rw [Polynomial.coe_mul, Polynomial.coe_mul, ← h, ← series_mul_den]; ring
  have h2 := congrArg (Polynomial.eval ((q ^ (-(j : ℤ)) : Rˣ) : R)) h1
  rw [eval_mul, eval_mul, eval_num q c hj, eval_den, prod_eq_zero hj, mul_zero] at h2
  · exact (mul_eq_zero.1 h2).resolve_left (mul_ne_zero hc (prod_ne_zero hq J j))
  · rw [add_neg_cancel, zpow_zero, Units.val_one, sub_self]

/-! ### Negative arguments -/

/-- The product of a polynomial in `t` and a series `Σ f(n) tⁿ` over all integers `n`. -/
def conv (D : R[X]) (f : ℤ → R) (n : ℤ) : R := D.sum fun i a => a * f (n - i)

theorem conv_add (D : R[X]) (f g : ℤ → R) (n : ℤ) :
    conv D (fun k => f k + g k) n = conv D f n + conv D g n := by
  simp only [conv, Polynomial.sum, mul_add, sum_add_distrib]

/-- **Chapoton, Lemma 2.6.** The series `F⁺ = Σ_{n ≥ 0} L([n]) tⁿ` and `F⁻ = Σ_{n < 0} L([n]) tⁿ`,
multiplied by `∏ⱼ (1 - qʲ t)`, are `N` and `-N`. So they are rational functions with sum zero. -/
theorem two_sided (q : Rˣ) (J : Finset ℕ) (c : ℕ → R) (n : ℤ) :
    conv (den q J) (fun k => if 0 ≤ k then expSum q J c k else 0) n =
        (if 0 ≤ n then (num q J c).coeff n.toNat else 0) ∧
      conv (den q J) (fun k => if k < 0 then expSum q J c k else 0) n =
        -(if 0 ≤ n then (num q J c).coeff n.toNat else 0) := by
  have h0 : conv (den q J) (expSum q J c) n = 0 := by
    have h1 : conv (den q J) (expSum q J c) n = ∑ j ∈ J, c j * ((q ^ ((j : ℤ) * n) : Rˣ) : R) *
        (den q J).eval ((q ^ (-(j : ℤ)) : Rˣ) : R) := by
      simp only [conv, Polynomial.sum, expSum, mul_sum]
      rw [sum_comm]
      refine sum_congr rfl fun j _ => ?_
      rw [eval_eq_sum, Polynomial.sum, mul_sum]
      refine sum_congr rfl fun i _ => ?_
      rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul, mul_sub, sub_eq_add_neg, zpow_add,
        Units.val_mul, neg_mul]
      ring
    rw [h1]
    refine sum_eq_zero fun j hj => ?_
    rw [eval_den, prod_eq_zero hj, mul_zero]
    rw [add_neg_cancel, zpow_zero, Units.val_one, sub_self]
  have h1 : conv (den q J) (fun k => if 0 ≤ k then expSum q J c k else 0) n =
      if 0 ≤ n then (num q J c).coeff n.toNat else 0 := by
    split_ifs with hn
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hn
      have h2 := congrArg (PowerSeries.coeff n) (series_mul_den q J c)
      rw [mul_comm, PowerSeries.coeff_mul, Polynomial.coeff_coe] at h2
      rw [Int.toNat_natCast, ← h2, conv, Polynomial.sum]
      simp only [Polynomial.coeff_coe, PowerSeries.coeff_mk]
      rw [Nat.sum_antidiagonal_eq_sum_range_succ
        (fun i k => (den q J).coeff i * expSum q J c (k : ℤ)) n]
      have h3 : ∀ i : ℕ, (den q J).coeff i *
          (if 0 ≤ (n : ℤ) - i then expSum q J c ((n : ℤ) - i) else 0) =
          if i ∈ range (n + 1) then (den q J).coeff i * expSum q J c ((n - i : ℕ) : ℤ) else 0 :=
        fun i => by
          by_cases hi : i ≤ n
          · rw [if_pos (by omega), if_pos (mem_range.2 (by omega)), Nat.cast_sub hi]
          · rw [if_neg (by omega), if_neg (by rw [mem_range]; omega), mul_zero]
      rw [sum_congr rfl fun i _ => h3 i, ← sum_filter, filter_mem_eq_inter, inter_comm]
      refine sum_subset inter_subset_left fun i hi hi' => ?_
      rw [notMem_support_iff.1 fun h => hi' (mem_inter.2 ⟨hi, h⟩), zero_mul]
    · refine sum_eq_zero fun i _ => ?_
      show (den q J).coeff i * (if 0 ≤ n - (i : ℤ) then expSum q J c (n - i) else 0) = 0
      rw [if_neg (by omega), mul_zero]
  refine ⟨h1, ?_⟩
  have h2 := conv_add (den q J) (fun k => if 0 ≤ k then expSum q J c k else 0)
    (fun k => if k < 0 then expSum q J c k else 0) n
  have h3 : (fun k : ℤ => (if 0 ≤ k then expSum q J c k else 0) +
      if k < 0 then expSum q J c k else 0) = expSum q J c := funext fun k => by
    rcases lt_or_ge k 0 with h | h
    · rw [if_neg (not_le.2 h), if_pos h, zero_add]
    · rw [if_pos h, if_neg (not_lt.2 h), add_zero]
  rw [h3, h0, h1] at h2
  linear_combination -h2

/-! ### Two special values -/

/-- **The value at infinity** (Chapoton, Proposition 4.5). If `y (1 - q) = 1`, the numerator of the
series with denominator `∏_{j ≤ d} (1 - qʲ t)` has the value `L(y) ∏_{1 ≤ j ≤ d} (1 - qʲ)` at
`t = 1`. So `(1 - t) F` has the value `L(1 / (1 - q))` there. -/
theorem eval_one_numerator (q : Rˣ) (d : ℕ) (c : ℕ → R) {y : R} (hy : y * (1 - q) = 1) :
    (num q (range (d + 1)) c).eval 1 =
      (expPoly q (range (d + 1)) c).eval y * ∏ i ∈ range d, (1 - (q : R) ^ (i + 1)) := by
  have h0 : 0 ∈ range (d + 1) := mem_range.2 d.succ_pos
  have h1 := eval_num q c h0
  have h2 : (expPoly q (range (d + 1)) c).eval y = c 0 := by
    have h3 : ((q : R) - 1) * y + 1 = 0 := by linear_combination -hy
    rw [expPoly, eval_finset_sum, sum_eq_single_of_mem 0 h0 fun j _ hj => ?_]
    · simp
    · simp [h3, hj]
  simp only [Nat.cast_zero, neg_zero, zpow_zero, Units.val_one, sub_zero, zpow_natCast,
    Units.val_pow_eq_pow_val] at h1
  rw [h1, h2]
  congr 1
  have h3 : (range (d + 1)).erase 0 = (range d).map ⟨Nat.succ, Nat.succ_injective⟩ := by
    ext i
    simp only [mem_erase, mem_range, mem_map, Function.Embedding.coeFn_mk]
    exact ⟨fun ⟨h4, h5⟩ => ⟨i - 1, by omega, by omega⟩, fun ⟨a, h4, h5⟩ => by omega⟩
  rw [h3, prod_map]; rfl

theorem coeff_expPoly_top (q : Rˣ) (d : ℕ) (c : ℕ → R) :
    (expPoly q (range (d + 1)) c).coeff d = c d * ((q : R) - 1) ^ d := by
  rw [expPoly, finset_sum_coeff, sum_eq_single_of_mem d (self_mem_range_succ d) fun j hj hjd => ?_]
  · have h1 := coeff_pow_of_natDegree_le (p := C ((q : R) - 1) * X + 1) (m := d) (n := 1)
      (by rw [← C_1]; exact natDegree_linear_le)
    rw [mul_one] at h1
    rw [coeff_C_mul, h1]; simp [coeff_one]
  · rw [coeff_C_mul, coeff_eq_zero_of_natDegree_lt, mul_zero]
    have := mem_range.1 hj
    exact (natDegree_factor_le q j).trans_lt (by omega)

/-- **The leading coefficient** (the main step of Chapoton, Proposition 4.9). -/
theorem leading_coeff (q : Rˣ) (d : ℕ) (c : ℕ → R) :
    qfact q d * (expPoly q (range (d + 1)) c).coeff d =
      (q : R) ^ (d + 1).choose 2 *
        (num q (range (d + 1)) c).eval ((q ^ (-(d : ℤ)) : Rˣ) : R) := by
  rw [coeff_expPoly_top, eval_num q c (self_mem_range_succ d)]
  have h1 : (range (d + 1)).erase d = range d := by
    rw [range_add_one, erase_insert notMem_range_self]
  have hs : ∀ d : ℕ, ∑ i ∈ range d, (i + 1) = (d + 1).choose 2 := fun d => by
    induction d with
    | zero => rfl
    | succ d ih => rw [sum_range_succ, ih, Nat.choose_succ_succ' (d + 1) 1, Nat.choose_one_right,
        add_comm]
  have h2 : (q : R) ^ (d + 1).choose 2 * ∏ i ∈ range d, (1 - ((q ^ ((i : ℤ) - d) : Rˣ) : R)) =
      ((q : R) - 1) ^ d * qfact q d := by
    rw [← prod_range_reflect]
    have h3 : (q : R) ^ (d + 1).choose 2 = ∏ i ∈ range d, (q : R) ^ (i + 1) := by
      rw [prod_pow_eq_pow_sum, hs]
    rw [h3, ← prod_mul_distrib, qfact, ← card_range d, ← prod_const, card_range,
      ← prod_mul_distrib]
    refine prod_congr rfl fun i hi => ?_
    have hi := mem_range.1 hi
    have h4 := sub_one_mul_qz_int q ((i : ℤ) + 1)
    have h5 : ((d - 1 - i : ℕ) : ℤ) - d = -((i : ℤ) + 1) := by omega
    have h6 : ((q ^ ((i : ℤ) + 1) : Rˣ) : R) = (q : R) ^ (i + 1) := by
      rw [← Units.val_pow_eq_pow_val, ← zpow_natCast]; push_cast; rfl
    rw [h5, ← h6, mul_sub, mul_one, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero,
      Units.val_one, ← h4]
    ring
  rw [h1]
  linear_combination (-(c d)) * h2

/-- **Chapoton, Lemma 4.8.** The polynomial `L(1 + q x)` has the values `L([n + 1])`, and its
coefficient of `x^d`, `d` the degree of `L`, is `q^d` times that of `L`. -/
theorem shift (q : Rˣ) (L : R[X]) :
    (∀ n : ℤ, (L.comp (C (q : R) * X + 1)).eval (qz q n) = L.eval (qz q (n + 1))) ∧
      (L.comp (C (q : R) * X + 1)).coeff L.natDegree = (q : R) ^ L.natDegree * L.leadingCoeff := by
  constructor
  · intro n
    have h := qz_add q 1 n
    have h1 : qz q 1 = 1 := by have := qz_natCast q 1; simpa using this
    rw [add_comm 1 n, h1, zpow_one] at h
    rw [eval_comp, h]; congr 1; simp; ring
  · have h1 : (C (q : R) * X + 1 : R[X]).natDegree ≤ 1 := by rw [← C_1]; exact natDegree_linear_le
    rw [comp, eval₂_eq_sum_range, finset_sum_coeff,
      sum_eq_single_of_mem L.natDegree (self_mem_range_succ _) fun j hj hjd => ?_]
    · have h2 := coeff_pow_of_natDegree_le (m := L.natDegree) h1
      rw [mul_one] at h2
      have h3 : (C (q : R) * X + 1 : R[X]).coeff 1 = q := by simp [coeff_one]
      rw [coeff_C_mul, h2, h3, mul_comm]; rfl
    · have := mem_range.1 hj
      have h2 := natDegree_pow_le_of_le j h1
      rw [coeff_C_mul, coeff_eq_zero_of_natDegree_lt (p := _ ^ j) (by omega), mul_zero]

/-! ### Over `ℚ(q)` -/

/-- Over `ℚ(q)`, every polynomial of degree at most `d` is a combination of the powers of
`(q - 1) x + 1`. -/
theorem exists_expansion {L : (RatFunc ℚ)[X]} {d : ℕ} (hL : L.natDegree ≤ d) :
    ∃ c, L = expPoly ratQ (range (d + 1)) c := by
  have hq : (ratQ : RatFunc ℚ) - 1 ≠ 0 := fun h => ratQ_zpow_ne_one 1 one_ne_zero
    (by rw [zpow_one]; exact Units.ext (sub_eq_zero.1 h))
  let u : (RatFunc ℚ)[X] := C ((ratQ : RatFunc ℚ) - 1)⁻¹ * (X - 1)
  have h1 : u.comp (C ((ratQ : RatFunc ℚ) - 1) * X + 1) = X := by
    simp only [u, mul_comp, C_comp, sub_comp, X_comp, one_comp, add_sub_cancel_right]
    rw [← mul_assoc, ← C_mul, inv_mul_cancel₀ hq, C_1, one_mul]
  have h2 : (L.comp u).natDegree < d + 1 := by
    refine Nat.lt_succ_of_le (natDegree_comp_le.trans ((Nat.mul_le_mul hL ?_).trans (mul_one d).le))
    refine (natDegree_C_mul_le _ _).trans ?_
    rw [← C_1]; exact natDegree_X_sub_C_le _
  refine ⟨(L.comp u).coeff, ?_⟩
  have h3 : L = (L.comp u).comp (C ((ratQ : RatFunc ℚ) - 1) * X + 1) := by
    rw [comp_assoc, h1, comp_X]
  conv_lhs => rw [h3, comp, eval₂_eq_sum_range' C h2]
  rfl

end MathlibExt.QPolynomialSeries
