/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: interpolation and duality of the nodes

Let `b i` be the nodes of a `q`-hypergeometric equation. `dual_coeff_ring` is the identity between the
coefficients of the series at the nodes and those of the dual series that inverts the Wronskian. It
is the sum of all residues of one rational function, and it holds over any commutative ring in which
`1 - b i q^m / (b j q^n)` is a unit unless `i = j` and `m = n`. The tool is `lagrange_top`: the top
coefficient of a polynomial by interpolation at nodes whose differences are units.

-- Ref: [garoufalidis-wheeler-modular] §3, Theorem 1.4.
-/
open Finset Polynomial

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {R ι : Type*} [CommRing R]

/-- **The top coefficient by interpolation**, over any commutative ring in which the differences of
the nodes are units. -/
theorem lagrange_top {κ : Type*} [DecidableEq κ] {s : Finset κ} {v : κ → R} (hv : ∀ k ∈ s, ∀ l ∈ s, k ≠ l → IsUnit (v k - v l)) (hs : s.Nonempty)
    {P : R[X]} (hP : P.degree < #s) :
    ∑ k ∈ s, P.eval (v k) * ∏ l ∈ s.erase k, Ring.inverse (v k - v l) = P.coeff (#s - 1) := by
  let L : κ → R[X] := fun k => C (∏ l ∈ s.erase k, Ring.inverse (v k - v l)) * ∏ l ∈ s.erase k, (X - C (v l))
  have hL : ∀ k ∈ s, ∀ m ∈ s, (L k).eval (v m) = if m = k then 1 else 0 := fun k hk m hm => by
    simp only [L, eval_mul, eval_C, eval_prod, eval_sub, eval_X]
    split_ifs with h
    · subst h
      rw [← prod_mul_distrib]
      exact prod_eq_one fun l hl => Ring.inverse_mul_cancel _ (hv _ hm _ (mem_of_mem_erase hl) (ne_of_mem_erase hl).symm)
    · exact mul_eq_zero_of_right _ (prod_eq_zero (mem_erase.2 ⟨h, hm⟩) (sub_self _))
  have hd : ∀ k ∈ s, (∏ l ∈ s.erase k, (X - C (v l))).natDegree ≤ #s - 1 := fun k hk =>
    (natDegree_prod_le _ _).trans ((sum_le_card_nsmul _ _ 1 fun l _ => natDegree_X_sub_C_le _).trans (by simp [card_erase_of_mem hk]))
  have hc : ∀ k ∈ s, (L k).coeff (#s - 1) = ∏ l ∈ s.erase k, Ring.inverse (v k - v l) := fun k hk => by
    have h1 := coeff_prod_of_natDegree_le (s := s.erase k) (f := fun l => X - C (v l)) (n := 1) fun l _ => natDegree_X_sub_C_le _
    rw [card_erase_of_mem hk, mul_one] at h1
    rw [coeff_C_mul, h1]
    exact (congrArg (_ * ·) (prod_eq_one fun l _ => by simp)).trans (mul_one _)
  have key : P = ∑ k ∈ s, C (P.eval (v k)) * L k := by
    rw [← sub_eq_zero]
    set D := P - ∑ k ∈ s, C (P.eval (v k)) * L k with hD
    have hdvd : ∏ k ∈ s, (X - C (v k)) ∣ D := by
      refine Finset.prod_dvd_of_coprime (fun k hk l hl h => ?_) fun m hm => dvd_iff_isRoot.2 ?_
      · exact isCoprime_X_sub_C_of_isUnit_sub (hv k hk l hl h)
      · simp only [IsRoot, hD, eval_sub, eval_finset_sum, eval_mul, eval_C]
        rw [sum_congr rfl fun k hk => by rw [hL k hk m hm, mul_ite, mul_one, mul_zero], sum_ite_eq s m, if_pos hm, sub_self]
    have hM : (∏ k ∈ s, (X - C (v k))).Monic := monic_prod_of_monic _ _ fun l _ => monic_X_sub_C _
    by_contra h0
    have hnt : Nontrivial R := ⟨⟨D.leadingCoeff, 0, leadingCoeff_ne_zero.2 h0⟩⟩
    have h2 := hM.not_dvd_of_degree_lt h0 (by
      rw [degree_eq_natDegree hM.ne_zero, natDegree_prod_of_monic _ _ fun l _ => monic_X_sub_C _]
      simp only [natDegree_X_sub_C, sum_const, smul_eq_mul, mul_one]
      refine (degree_sub_le _ _).trans_lt (max_lt hP ((degree_sum_le _ _).trans_lt ((Finset.sup_lt_iff (WithBot.bot_lt_coe _)).2 fun k hk => ?_)))
      refine degree_le_natDegree.trans_lt ?_
      have : 0 < #s := hs.card_pos
      refine WithBot.coe_lt_coe.2 (Nat.lt_of_le_of_lt ((natDegree_C_mul_le _ _).trans ((natDegree_C_mul_le _ _).trans (hd k hk))) (by simp; omega)))
    exact h2 hdvd
  conv_rhs => rw [key, finset_sum_coeff]
  exact sum_congr rfl fun k hk => by rw [coeff_C_mul, hc k hk]

/-- `1 - u` -/
def oneSub (u : Rˣ) : R := 1 - u
/-- its inverse, when there is one -/
noncomputable def oneSubInv (u : Rˣ) : R := Ring.inverse (1 - (u : R))

theorem oneSub_flip (u : Rˣ) : oneSub u = -(u : R) * oneSub u⁻¹ := by
  unfold oneSub; linear_combination -(Units.mul_inv u)

theorem oneSubInv_flip (u : Rˣ) : oneSubInv u = -((u⁻¹ : Rˣ) : R) * oneSubInv u⁻¹ := by
  have h1 : (1 - (u : R)) = ((-u : Rˣ) : R) * (1 - ((u⁻¹ : Rˣ) : R)) := by
    rw [Units.val_neg]; linear_combination -(Units.mul_inv u)
  unfold oneSubInv
  rw [h1, Ring.mul_inverse_rev, Ring.inverse_unit, mul_comm, inv_neg, Units.val_neg]

/-- general term of the series attached to the `j`-th node, `t = 1` -/
noncomputable def upperTermUnit [Fintype ι] (a b : ι → Rˣ) (q : Rˣ) (j : ι) (m : ℕ) : R :=
  ∏ s ∈ range m, ∏ i, oneSub (q * a i / b j * q ^ s) * oneSubInv (q * b i / b j * q ^ s)
/-- general term of the dual series -/
noncomputable def dualTermUnit [Fintype ι] (a b : ι → Rˣ) (q : Rˣ) (j : ι) (n : ℕ) : R :=
  ∏ s ∈ range n, ∏ i, ((q * a i / b i : Rˣ) : R) * (oneSub (b j / a i * q ^ s) * oneSubInv (q * b j / b i * q ^ s))
/-- the weight of the `j`-th node -/
noncomputable def nodeWeightUnit [Fintype ι] [DecidableEq ι] (b : ι → Rˣ) (j : ι) : R := ∏ i, if i = j then 1 else oneSubInv (b i / b j)

/-- identities between monomials in units -/
macro "units" : tactic => `(tactic| (apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_div, ofMul_pow, ofMul_inv, pow_add, pow_one, pow_succ]; abel))

theorem prod_split (f : Rˣ → R) (q x : Rˣ) (m n : ℕ) :
    ∏ l ∈ range (m + n), f (x * q ^ m / q ^ l) = (∏ l ∈ range m, f (q * x * q ^ l)) * ∏ s ∈ range n, f (x / q ^ s) := by
  rw [prod_range_add]
  congr 1
  · rw [← prod_range_reflect]
    refine prod_congr rfl fun l hl => ?_
    have hl := mem_range.1 hl
    obtain ⟨k, rfl⟩ : ∃ k, m = l + 1 + k := ⟨m - l - 1, by omega⟩
    rw [show l + 1 + k - 1 - l = k by omega]; congr 1; units
  · exact prod_congr rfl fun s _ => by congr 1; units

theorem weight [Fintype ι] [DecidableEq ι] (a b : ι → Rˣ) (q : Rˣ) (j : ι) (m n : ℕ) :
    (∏ i, ∏ l ∈ range (m + n), oneSub (a i / b j * q ^ m / q ^ l)) *
      ∏ k ∈ (univ ×ˢ range (m + n + 1)).erase (j, m), oneSubInv (b k.1 / b j * q ^ m / q ^ k.2) = nodeWeightUnit b j * (upperTermUnit a b q j m * dualTermUnit a b q j n) := by
  have h1 : ∏ k ∈ (univ ×ˢ range (m + n + 1)).erase (j, m), oneSubInv (b k.1 / b j * q ^ m / q ^ k.2) =
      ∏ i, ∏ l ∈ range (m + n + 1), if (i, l) = (j, m) then 1 else oneSubInv (b i / b j * q ^ m / q ^ l) := by
    rw [← prod_product', ← mul_prod_erase (univ ×ˢ range (m + n + 1)) _ (show (j, m) ∈ _ by simp; (try omega)), if_pos rfl, one_mul]
    exact prod_congr rfl fun k hk => (if_neg (ne_of_mem_erase hk)).symm
  have h2 : ∀ i, (∏ l ∈ range (m + n + 1), if (i, l) = (j, m) then 1 else oneSubInv (b i / b j * q ^ m / q ^ l)) =
      (∏ l ∈ range m, oneSubInv (q * b i / b j * q ^ l)) * (if i = j then 1 else oneSubInv (b i / b j)) *
        ∏ s ∈ range n, oneSubInv (b i / b j / q ^ (s + 1)) := fun i => by
    have h3 := prod_split oneSubInv q (b i / b j) m 0
    simp only [add_zero, range_zero, prod_empty, mul_one] at h3
    rw [show m + n + 1 = m + (n + 1) by ring, prod_range_add, prod_range_succ', add_zero, mul_assoc]
    congr 1
    · rw [show (∏ l ∈ range m, oneSubInv (q * b i / b j * q ^ l)) = ∏ l ∈ range m, oneSubInv (q * (b i / b j) * q ^ l) from
        prod_congr rfl fun _ _ => by rw [mul_div_assoc], ← h3]
      exact prod_congr rfl fun l hl => if_neg fun h => (mem_range.1 hl).ne (congrArg Prod.snd h)
    · rw [mul_comm]
      congr 1
      · simp only [Prod.mk.injEq, and_true]
        rw [mul_div_assoc, div_self', mul_one]
      · refine prod_congr rfl fun s _ => ?_
        rw [if_neg fun h => by have := congrArg Prod.snd h; simp at this]
        congr 1; units
  rw [h1]
  simp only [h2, prod_split oneSub]
  rw [← prod_mul_distrib, nodeWeightUnit, upperTermUnit, dualTermUnit, prod_comm (s := range m), prod_comm (s := range n), ← prod_mul_distrib, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  have h4 : ∀ s, oneSub (a i / b j / q ^ s) * oneSubInv (b i / b j / q ^ (s + 1)) = ((q * a i / b i : Rˣ) : R) * (oneSub (b j / a i * q ^ s) * oneSubInv (q * b j / b i * q ^ s)) := fun s => by
    rw [oneSub_flip, oneSubInv_flip, show (a i / b j / q ^ s)⁻¹ = b j / a i * q ^ s by units, show (b i / b j / q ^ (s + 1))⁻¹ = q * b j / b i * q ^ s by units,
      show q * a i / b i = (a i / b j / q ^ s) * (q * b j / b i * q ^ s) by units]
    simp only [Units.val_mul]; ring
  have h5 : (∏ s ∈ range n, oneSub (a i / b j / q ^ s)) * ∏ s ∈ range n, oneSubInv (b i / b j / q ^ (s + 1)) =
      ∏ s ∈ range n, ((q * a i / b i : Rˣ) : R) * (oneSub (b j / a i * q ^ s) * oneSubInv (q * b j / b i * q ^ s)) := by
    rw [← prod_mul_distrib, prod_congr rfl fun s _ => h4 s]
  rw [← h5, prod_mul_distrib (s := range m), show (∏ s ∈ range m, oneSub (q * a i / b j * q ^ s)) = ∏ s ∈ range m, oneSub (q * (a i / b j) * q ^ s) from
    prod_congr rfl fun s _ => by rw [mul_div_assoc q]]
  ring

/-- **Duality of the coefficients**, over any commutative ring in which `b i q^m - b j q^n` is a
unit unless `i = j` and `m = n`: the sum over all nodes of the residues of one rational function. -/
theorem dual_coeff_ring [Fintype ι] [DecidableEq ι] {a b : ι → Rˣ} {q : Rˣ}
    (hd : ∀ i j, ∀ m n : ℕ, (i = j → m ≠ n) → IsUnit (1 - ((b i * q ^ m / (b j * q ^ n) : Rˣ) : R))) (N : ℕ) {i₀ : ℕ} (hi : i₀ < Fintype.card ι) :
    ∑ j, nodeWeightUnit b j * (((q / b j) ^ i₀ : Rˣ) : R) * ∑ x ∈ antidiagonal N, ((q : R) ^ i₀) ^ x.1 * (upperTermUnit a b q j x.1 * dualTermUnit a b q j x.2) = if i₀ = 0 then 1 else 0 := by
  set r := Fintype.card ι
  let s : Finset (ι × ℕ) := univ ×ˢ range (N + 1)
  let v : ι × ℕ → Rˣ := fun k => b k.1 / q ^ (k.2 + 1)
  have hsub : ∀ x y : Rˣ, (x : R) - y = x * oneSub (y / x) := fun x y => by
    unfold oneSub; rw [mul_sub, ← Units.val_mul, show x * (y / x) = y by units, mul_one]
  have hsubi : ∀ x y : Rˣ, Ring.inverse ((x : R) - y) = ((x⁻¹ : Rˣ) : R) * oneSubInv (y / x) := fun x y => by
    rw [hsub, Ring.mul_inverse_rev, Ring.inverse_unit, mul_comm]; rfl
  have hv : ∀ k ∈ s, ∀ l ∈ s, k ≠ l → IsUnit ((v k : R) - v l) := fun k _ l _ h => by
    rw [hsub]
    refine (Units.isUnit _).mul ?_
    have := hd l.1 k.1 k.2 l.2 fun h1 h2 => h (Prod.ext h1.symm h2)
    rwa [show b l.1 * q ^ k.2 / (b k.1 * q ^ l.2) = v l / v k by simp only [v]; units] at this
  have hcard : #s = r * (N + 1) := by simp [s, r]
  have hr : 0 < r := by omega
  let Q : R[X] := ∏ k ∈ (univ : Finset ι) ×ˢ range N, (X - C ((a k.1 / q ^ (k.2 + 1) : Rˣ) : R))
  have hQ : Q.Monic := monic_prod_of_monic _ _ fun l _ => monic_X_sub_C _
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  have hQd : Q.natDegree = r * N := by
    rw [natDegree_prod_of_monic _ _ fun l _ => monic_X_sub_C _]; simp [r]
  have hPm : (X ^ (r - 1 - i₀) * Q).Monic := (monic_X_pow _).mul hQ
  have hPd : (X ^ (r - 1 - i₀) * Q).natDegree = r - 1 - i₀ + r * N := by
    rw [(monic_X_pow _).natDegree_mul hQ, natDegree_X_pow, hQd]
  have h1 := lagrange_top hv (by rw [← card_pos, hcard]; positivity) (P := X ^ (r - 1 - i₀) * Q) (by
    rw [degree_eq_natDegree hPm.ne_zero, hPd, hcard, mul_add]; exact_mod_cast (by omega))
  have h2 : (X ^ (r - 1 - i₀) * Q).coeff (#s - 1) = if i₀ = 0 then 1 else 0 := by
    split_ifs with h
    · rw [show #s - 1 = (X ^ (r - 1 - i₀) * Q).natDegree by rw [hPd, hcard, mul_add]; omega]; exact hPm
    · exact coeff_eq_zero_of_natDegree_lt (by rw [hPd, hcard, mul_add]; omega)
  rw [← h2, ← h1, sum_product]
  refine sum_congr rfl fun j _ => ?_
  rw [Nat.sum_antidiagonal_eq_sum_range_succ_mk, mul_sum]
  refine sum_congr rfl fun m hmm => ?_
  have hm := mem_range.1 hmm
  obtain ⟨n, rfl⟩ : ∃ n, N = m + n := ⟨N - m, by omega⟩
  have hw := weight a b q j m n
  rw [show m + n - m = n by omega]
  have e1 : eval (v (j, m) : R) Q = ((v (j, m) ^ (r * (m + n)) : Rˣ) : R) * ∏ i, ∏ l ∈ range (m + n), oneSub (a i / b j * q ^ m / q ^ l) := by
    rw [← prod_product', show r * (m + n) = #((univ : Finset ι) ×ˢ range (m + n)) by simp [r], Units.val_pow_eq_pow_val, ← prod_const, ← prod_mul_distrib, eval_prod]
    refine prod_congr rfl fun k _ => ?_
    simp only [eval_sub, eval_X, eval_C]
    rw [hsub]; congr 2; simp only [v]; units
  have e2 : ∏ l ∈ s.erase (j, m), Ring.inverse ((v (j, m) : R) - v l) = (((v (j, m) ^ (r * (m + n + 1) - 1))⁻¹ : Rˣ) : R) *
      ∏ k ∈ (univ ×ˢ range (m + n + 1)).erase (j, m), oneSubInv (b k.1 / b j * q ^ m / q ^ k.2) := by
    rw [show r * (m + n + 1) - 1 = #(s.erase (j, m)) by rw [card_erase_of_mem (mem_product.2 ⟨mem_univ _, hmm⟩), hcard], ← inv_pow, Units.val_pow_eq_pow_val,
      ← prod_const, ← prod_mul_distrib]
    refine prod_congr rfl fun k _ => ?_
    rw [hsubi]; congr 2; simp only [v]; units
  rw [eval_mul, eval_pow, eval_X, e1, e2]
  have e3 : v (j, m) ^ (r - 1 - i₀) * v (j, m) ^ (r * (m + n)) * (v (j, m) ^ (r * (m + n + 1) - 1))⁻¹ = (q / b j) ^ i₀ * (q ^ i₀) ^ m := by
    rw [show r * (m + n + 1) - 1 = (r - 1 - i₀) + r * (m + n) + i₀ by rw [mul_add]; omega, pow_add _ _ i₀, pow_add, mul_inv, mul_inv_cancel_left, ← inv_pow,
      ← pow_mul, mul_comm i₀ m, pow_mul, ← mul_pow]
    congr 1; simp only [v]; units
  have e4 := congrArg (Units.val) e3
  rw [Units.val_mul, Units.val_mul, Units.val_mul, Units.val_pow_eq_pow_val _ (r - 1 - i₀), Units.val_pow_eq_pow_val _ m, Units.val_pow_eq_pow_val q i₀] at e4
  linear_combination (nodeWeightUnit b j * (upperTermUnit a b q j m * dualTermUnit a b q j n)) * (-e4) - ((v (j, m) : R) ^ (r - 1 - i₀) * ((v (j, m) ^ (r * (m + n)) : Rˣ) : R) * (((v (j, m) ^ (r * (m + n + 1) - 1))⁻¹ : Rˣ) : R)) * hw

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
