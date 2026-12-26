/-
# Cyclotomic collapse of the q-Pochhammer denominator (Φ_b workplan result L1)

This file proves the *finite root-of-unity reduction* of the q-Pochhammer
symbol `(x; q)_N` evaluated at a primitive `N`-th root of unity `q = ζ_N`.

At a primitive `N`-th root of unity the infinite/contour q-Pochhammer product
collapses to a finite one, and that finite product telescopes against the
cyclotomic factorisation `Y^N - 1 = ∏_{k<N}(Y - ζ^k)`:

    ∏_{k=0}^{N-1} (1 - x·ζ^k) = 1 - x^N .

This is the `contour → finite-algebra` step of the Φ_b construction
(PR #3768, bean qou-b8iu): it turns the analytic q-Pochhammer denominator
into a polynomial in `x` whose only zeros are the `N`-th roots of `1`.

The result is stated over an integral domain `R` (§7c base-ring convention), which is
what the cyclotomic factorisation requires.
-/
import Mathlib.RingTheory.RootsOfUnity.Basic
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.Tactic

namespace CyclotomicDilogCollapse

open Polynomial Finset

/-- Constructive cyclotomic factorisation over any integral domain (`0` `DecidableEq R`):
`X ^ N - 1 = ∏ k ∈ range N, (X - C (ζ ^ k))` for a primitive `N`-th root of unity `ζ` (`0 < N`). -/
private lemma X_pow_sub_one_eq_prod_range {R : Type*} [CommRing R] [IsDomain R] {N : ℕ}
    (hN : 0 < N) {ζ : R} (hζ : IsPrimitiveRoot ζ N) :
    (X ^ N - 1 : R[X]) = ∏ k ∈ Finset.range N, (X - C (ζ ^ k)) := by
  set P : R[X] := X ^ N - 1
  set Q : R[X] := ∏ i ∈ Finset.range N, (X - C (ζ ^ i))
  have hdvd : ∀ k ≤ N, (∏ i ∈ Finset.range k, (X - C (ζ ^ i))) ∣ (P - Q) := by
    intro k
    induction k with
    | zero =>
      intro _
      rw [Finset.prod_range_zero]
      exact one_dvd _
    | succ k ih =>
      intro hk1
      have hk : k < N := Nat.lt_of_succ_le hk1
      obtain ⟨H, hH⟩ := ih (Nat.le_of_succ_le hk1)
      have hP0 : eval (ζ ^ k) P = 0 := by
        simp only [P, eval_sub, eval_pow, eval_X, eval_one]
        rw [← pow_mul, mul_comm k N, pow_mul, hζ.pow_eq_one, one_pow, sub_self]
      have hQ0 : eval (ζ ^ k) Q = 0 := by
        rw [eval_prod]
        exact Finset.prod_eq_zero (Finset.mem_range.mpr hk) (by simp)
      have hGH0 : eval (ζ ^ k) (∏ i ∈ Finset.range k, (X - C (ζ ^ i))) * eval (ζ ^ k) H = 0 := by
        have h0 : eval (ζ ^ k) (P - Q) = 0 := by rw [eval_sub, hP0, hQ0, sub_self]
        rwa [hH, eval_mul] at h0
      have hGne : eval (ζ ^ k) (∏ i ∈ Finset.range k, (X - C (ζ ^ i))) ≠ 0 := by
        rw [eval_prod]
        refine Finset.prod_ne_zero_iff.mpr fun i hi => ?_
        simp only [eval_sub, eval_X, eval_C]
        refine sub_ne_zero.mpr fun heq => ?_
        have hik : i < k := Finset.mem_range.mp hi
        exact (Nat.ne_of_lt hik) (hζ.pow_inj (lt_trans hik hk) hk heq.symm)
      have hHroot : IsRoot H (ζ ^ k) := (mul_eq_zero.mp hGH0).resolve_left hGne
      obtain ⟨H', rfl⟩ := dvd_iff_isRoot.mpr hHroot
      refine ⟨H', ?_⟩
      rw [hH, Finset.prod_range_succ, mul_assoc]
  have hPm : P.Monic := by
    simpa only [P, C_1] using monic_X_pow_sub_C (1 : R) hN.ne'
  have hPdeg : P.natDegree = N := by
    simpa only [P, C_1] using natDegree_X_pow_sub_C (n := N) (r := (1 : R))
  have hQm : Q.Monic := monic_prod_of_monic _ _ fun i _ => monic_X_sub_C _
  have hQdeg : Q.natDegree = N := by
    rw [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, Finset.sum_const, Finset.card_range, smul_eq_mul, mul_one]
  suffices hsub : P - Q = 0 from sub_eq_zero.mp hsub
  by_contra hne
  have hge : N ≤ (P - Q).natDegree := by
    rw [← hQdeg]
    exact natDegree_le_of_dvd (hdvd N le_rfl) hne
  have hcoeff : ∀ m, N ≤ m → (P - Q).coeff m = 0 := by
    intro m hm
    rw [coeff_sub]
    rcases eq_or_lt_of_le hm with rfl | hlt
    · have hcP : P.coeff N = 1 := by rw [← hPdeg, ← leadingCoeff]; exact hPm
      have hcQ : Q.coeff N = 1 := by rw [← hQdeg, ← leadingCoeff]; exact hQm
      rw [hcP, hcQ, sub_self]
    · rw [coeff_eq_zero_of_natDegree_lt (hPdeg ▸ hlt),
        coeff_eq_zero_of_natDegree_lt (hQdeg ▸ hlt), sub_self]
  exact leadingCoeff_ne_zero.mpr hne (hcoeff _ hge)

/-- The coefficient reversal of `∏ₖ (X − aₖ)` is `∏ₖ (1 − aₖX)`. -/
private lemma reverse_prod_X_sub_C {R : Type*} [CommRing R] [IsDomain R] (a : ℕ → R) (N : ℕ) :
    (∏ k ∈ Finset.range N, (X - C (a k))).reverse = ∏ k ∈ Finset.range N, (1 - C (a k) * X) := by
  induction N with
  | zero => rw [Finset.prod_range_zero, Finset.prod_range_zero, ← C_1, reverse_C]
  | succ n ih =>
    have h1 : (X - C (a n)).reverse = 1 - C (a n) * X := by
      rw [reverse, natDegree_X_sub_C, sub_eq_add_neg, ← C_neg, reflect_add, reflect_C,
        reflect_one_X, C_neg]
      ring
    rw [Finset.prod_range_succ, Finset.prod_range_succ, reverse_mul_of_domain, ih, h1]

/-- **Cyclotomic collapse.** Over an integral domain `R`, if `ζ` is a primitive `N`-th
root of unity (`N > 0`), then for every `x : R`,
`∏_{k=0}^{N-1} (1 - x·ζ^k) = 1 - x^N`.

This is the finite root-of-unity reduction of the q-Pochhammer denominator
`(x; q)_N` at `q = ζ_N`. It is the factorisation of `X^N − 1` with its coefficients reversed. -/
theorem cyclotomic_collapse
    {R : Type*} [CommRing R] [IsDomain R] {ζ : R} {N : ℕ} (hN : 0 < N)
    (hζ : IsPrimitiveRoot ζ N) (x : R) :
    ∏ k ∈ Finset.range N, (1 - x * ζ ^ k) = 1 - x ^ N := by
  have hrev := congrArg reverse (X_pow_sub_one_eq_prod_range hN hζ)
  have hl : (X ^ N - 1 : R[X]).reverse = 1 - X ^ N := by
    rw [reverse, ← C_1, natDegree_X_pow_sub_C, sub_eq_add_neg, ← C_neg, reflect_add, reflect_C,
      reflect_monomial, revAt_le le_rfl]
    simp [sub_eq_add_neg]
  rw [hl, reverse_prod_X_sub_C] at hrev
  have h := congrArg (eval x) hrev
  simp only [eval_sub, eval_one, eval_pow, eval_X, eval_prod, eval_mul, eval_C] at h
  rw [h]
  exact Finset.prod_congr rfl fun k _ => by rw [mul_comm]

end CyclotomicDilogCollapse
