/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.Functional

/-!
# Expansion in binomial polynomials, in several variables

A polynomial in several variables with `p`-integral values is a combination of products of
binomial polynomials with `p`-integral coefficients.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

variable {p : ℕ} [hp : Fact p.Prime]

/-- The binomial polynomials up to degree `n` span the polynomials of degree at most `n`. -/
theorem exists_binP_expansion (n : ℕ) (f : ℚ[X]) (hf : f.natDegree ≤ n) :
    ∃ s : ℕ → ℚ, (∀ k, n < k → s k = 0) ∧ f = ∑ k ∈ range (n + 1), C (s k) * binP k 0 := by
  have hb : ∀ k, (binP k 0).coeff k = (k.factorial : ℚ)⁻¹ := by
    intro k
    have hm : (∏ i ∈ range k, (X - C ((0 : ℚ) + i))).Monic := monic_prod_of_monic _ _ fun i _ =>
      monic_X_sub_C _
    have hd : (∏ i ∈ range k, (X - C ((0 : ℚ) + i))).natDegree = k := by
      rw [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _]
      simp only [natDegree_X_sub_C, sum_const, card_range, smul_eq_mul, mul_one]
    have := hm.coeff_natDegree
    rw [hd] at this
    rw [binP, coeff_C_mul, this, mul_one]
  induction n generalizing f with
  | zero =>
    refine ⟨fun k => if k = 0 then f.coeff 0 else 0, fun k hk => if_neg hk.ne', ?_⟩
    rw [eq_C_of_natDegree_le_zero hf]
    simp [binP]
  | succ n ih =>
    have hfac : ((n + 1).factorial : ℚ) ≠ 0 := by exact_mod_cast (n + 1).factorial_ne_zero
    obtain ⟨s, hs, e⟩ := ih (f - C (f.coeff (n + 1) * (n + 1).factorial) * binP (n + 1) 0) (by
      rw [natDegree_le_iff_coeff_eq_zero]
      intro N hN
      rw [coeff_sub, coeff_C_mul]
      rcases (Nat.succ_le_of_lt hN).eq_or_lt with h | h
      · rw [← h, hb, mul_assoc, mul_inv_cancel₀ hfac, mul_one, sub_self]
      · rw [coeff_eq_zero_of_natDegree_lt (hf.trans_lt h),
          coeff_eq_zero_of_natDegree_lt ((natDegree_binP_le _ _).trans_lt h), mul_zero, sub_zero])
    refine ⟨fun k => if k = n + 1 then f.coeff (n + 1) * (n + 1).factorial else s k,
      fun k hk => ?_, ?_⟩
    · dsimp only
      rw [if_neg (by omega), hs k (by omega)]
    · simp only []
      rw [sum_range_succ, if_pos rfl,
        sum_congr rfl (g := fun k => C (s k) * binP k 0) fun k hk => by
        rw [if_neg (by have := mem_range.1 hk; omega)], ← e]
      ring

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The expansion, after applying a linear functional in each variable. -/
theorem expansion_apply (S : Finset (ι → ℕ)) (a : (ι → ℕ) → ℚ) {s : ℕ → ℕ → ℚ}
    (hs0 : ∀ e k, e < k → s e k = 0)
    (hs : ∀ e, (2 * X + 1 : ℚ[X]) ^ e = ∑ k ∈ range (e + 1), C (s e k) * binP k 0)
    {M : ℕ} (hM : ∀ e ∈ S, ∀ j, e j ≤ M) {F : Type*} [CommRing F] [Algebra ℚ F]
    (N : ι → ℚ[X] →ₗ[ℚ] F) :
    ∑ e ∈ S, algebraMap ℚ F (a e) * ∏ j, N j ((2 * X + 1) ^ e j) =
      ∑ k ∈ Fintype.piFinset fun _ : ι => range (M + 1),
        algebraMap ℚ F (∑ e ∈ S, a e * ∏ j, s (e j) (k j)) * ∏ j, N j (binP (k j) 0) := by
  have h1 : ∀ e ∈ S, ∏ j, N j ((2 * X + 1) ^ e j) =
      ∑ k ∈ Fintype.piFinset fun _ => range (M + 1),
        algebraMap ℚ F (∏ j, s (e j) (k j)) * ∏ j, N j (binP (k j) 0) := by
    intro e he
    have h2 : ∀ j, N j ((2 * X + 1) ^ e j) =
        ∑ k ∈ range (M + 1), algebraMap ℚ F (s (e j) k) * N j (binP k 0) := by
      intro j
      rw [hs (e j), map_sum]
      have h3 : range (e j + 1) ⊆ range (M + 1) := range_subset_range.2 (by
        have := hM e he j; omega)
      rw [← sum_subset h3 (fun k _ hk => by
        rw [hs0 _ _ (by simpa [Nat.lt_iff_add_one_le] using hk), map_zero, zero_mul])]
      refine sum_congr rfl fun k _ => ?_
      rw [← smul_eq_C_mul, map_smul, Algebra.smul_def]
    simp_rw [h2]
    rw [prod_univ_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [prod_mul_distrib, map_prod]
  rw [sum_congr rfl fun e he => by rw [h1 e he]]
  simp_rw [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun k _ => ?_
  rw [map_sum, sum_mul]
  refine sum_congr rfl fun e _ => ?_
  rw [map_mul]; ring

/-- **Binomial expansion of an integer-valued polynomial in several variables.** The polynomial
`∑ a e ∏ (2 X_j + 1) ^ (e j)` with `p`-integral values at natural numbers is a combination of
products of binomial polynomials, with `p`-integral coefficients, and only exponents below those
of the original monomials occur. The identity is stated after applying linear functionals in each
variable, with values in two rings. -/
theorem exists_binomial_expansion (S : Finset (ι → ℕ)) (a : (ι → ℕ) → ℚ)
    (hint : ∀ b : ι → ℕ, ∑ e ∈ S, a e * ∏ j, (2 * (b j : ℚ) + 1) ^ e j ∈ ratAt p)
    {E E' : Type*} [CommRing E] [Algebra ℚ E] [CommRing E'] [Algebra ℚ E']
    (L : ι → ℚ[X] →ₗ[ℚ] E) (L' : ι → ℚ[X] →ₗ[ℚ] E') :
    ∃ (T : Finset (ι → ℕ)) (c : (ι → ℕ) → ratAt p),
      (∀ k ∈ T, c k ≠ 0 → ∃ e ∈ S, a e ≠ 0 ∧ ∀ j, k j ≤ e j) ∧
      ∑ e ∈ S, algebraMap ℚ E (a e) * ∏ j, L j ((2 * X + 1) ^ e j) =
        ∑ k ∈ T, algebraMap ℚ E (c k) * ∏ j, L j (binP (k j) 0) ∧
      ∑ e ∈ S, algebraMap ℚ E' (a e) * ∏ j, L' j ((2 * X + 1) ^ e j) =
        ∑ k ∈ T, algebraMap ℚ E' (c k) * ∏ j, L' j (binP (k j) 0) := by
  have hex : ∀ e : ℕ, ∃ s : ℕ → ℚ, (∀ k, e < k → s k = 0) ∧
      ((2 * X + 1 : ℚ[X]) ^ e) = ∑ k ∈ range (e + 1), C (s k) * binP k 0 := fun e =>
    exists_binP_expansion e _ (by
      refine natDegree_pow_le.trans ?_
      have : (2 * X + 1 : ℚ[X]).natDegree ≤ 1 := by
        rw [show (2 * X + 1 : ℚ[X]) = C 2 * X + C 1 by rw [C_1]; rfl]; exact natDegree_linear_le
      nlinarith)
  choose s hs0 hs using hex
  obtain ⟨M, hM⟩ : ∃ M : ℕ, ∀ e ∈ S, ∀ j, e j ≤ M := by
    refine ⟨∑ e ∈ S, ∑ j, e j, fun e he j => ?_⟩
    exact (single_le_sum (f := fun j => e j) (fun _ _ => Nat.zero_le _) (mem_univ j)).trans
      (single_le_sum (f := fun e : ι → ℕ => ∑ j, e j) (fun _ _ => Nat.zero_le _) he)
  let T : Finset (ι → ℕ) := Fintype.piFinset fun _ => range (M + 1)
  let c : (ι → ℕ) → ℚ := fun k => ∑ e ∈ S, a e * ∏ j, s (e j) (k j)
  have hcT : ∀ k, k ∉ T → c k = 0 := by
    intro k hk
    obtain ⟨j, hj⟩ : ∃ j, M < k j := by
      by_contra hcon
      push_neg at hcon
      exact hk (Fintype.mem_piFinset.2 fun j => mem_range.2 (Nat.lt_succ_of_le (hcon j)))
    refine sum_eq_zero fun e he => ?_
    rw [prod_eq_zero (mem_univ j) (hs0 _ _ ((hM e he j).trans_lt hj)), mul_zero]
  -- integrality by evaluation
  have hcint : ∀ (n : ℕ) (k : ι → ℕ), ∑ j, k j = n → c k ∈ ratAt p := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro k hk
      by_cases hkT : k ∈ T
      swap
      · rw [hcT k hkT]; exact Subring.zero_mem _
      have h1 := expansion_apply S a hs0 hs hM (F := ℚ) fun j => Polynomial.leval (k j : ℚ)
      have h2 : ∑ e ∈ S, algebraMap ℚ ℚ (a e) * ∏ j, Polynomial.leval (k j : ℚ)
          ((2 * X + 1) ^ e j) ∈ ratAt p := by
        convert hint k using 2 with e
        simp [Polynomial.leval]
      rw [h1, ← add_sum_erase _ _ hkT] at h2
      have h3 : ∀ l : ι → ℕ, ∏ j, Polynomial.leval (k j : ℚ) (binP (l j) 0) =
          ((∏ j, ((k j).choose (l j) : ℤ) : ℤ) : ℚ) := by
        intro l
        rw [Int.cast_prod]
        refine prod_congr rfl fun j _ => ?_
        have := eval_binP (l j) (k j : ℤ) 0
        rw [sub_zero, Ring.choose_natCast] at this
        simpa [Polynomial.leval] using this
      have h4 : ∑ l ∈ T.erase k, algebraMap ℚ ℚ (c l) *
          ∏ j, Polynomial.leval (k j : ℚ) (binP (l j) 0) ∈ ratAt p := by
        refine Subring.sum_mem _ fun l hl => ?_
        rw [h3]
        by_cases hle : ∀ j, l j ≤ k j
        · obtain ⟨j, hj⟩ : ∃ j, l j ≠ k j := by
            by_contra hcon
            push_neg at hcon
            exact (mem_erase.1 hl).1 (funext hcon)
          have hlt : ∑ j, l j < n := by
            rw [← hk]
            exact sum_lt_sum (fun j _ => hle j) ⟨j, mem_univ j, lt_of_le_of_ne (hle j) hj⟩
          exact Subring.mul_mem _ (ih _ hlt l rfl) (int_mem_ratAt _)
        · push_neg at hle
          obtain ⟨j, hj⟩ := hle
          rw [prod_eq_zero (mem_univ j) (by rw [Nat.choose_eq_zero_of_lt hj]; rfl)]
          simp
      have h5 := Subring.sub_mem _ h2 h4
      rw [add_sub_cancel_right, h3] at h5
      simpa using h5
  refine ⟨T, fun k => ⟨c k, hcint _ k rfl⟩, ?_, expansion_apply S a hs0 hs hM L,
    expansion_apply S a hs0 hs hM L'⟩
  intro k _ hk
  have hk : c k ≠ 0 := fun h => hk (Subtype.ext h)
  obtain ⟨e, he, hne⟩ := exists_ne_zero_of_sum_ne_zero hk
  refine ⟨e, he, left_ne_zero_of_mul hne, fun j => ?_⟩
  by_contra hcon
  exact right_ne_zero_of_mul hne (prod_eq_zero (mem_univ j) (hs0 _ _ (not_le.1 hcon)))

end MathlibExt.GaussianComparison
