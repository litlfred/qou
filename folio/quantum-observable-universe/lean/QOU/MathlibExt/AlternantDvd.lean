/-
Copyright (c) 2026. Released under CC BY 4.0.
-/
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Data.Fintype.Perm
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.Ideal.Maximal
import Mathlib.Algebra.BigOperators.Associated
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Order.Interval.Finset.Fin

/-!
# The Vandermonde determinant divides every alternant

For `α : Fin n → ℕ` the polynomial alternant is `alt α = ∑_σ sgn σ ∏_i X_{σ i} ^ α_i`. We
prove that the Vandermonde product `∏_{i<j} (X_j - X_i)` divides every `alt α` over a
characteristic-zero domain. This is the divisibility half of the Weyl character formula
for `U(n)`: the quotient `alt (λ + δ) / alt δ` is a polynomial (the Schur polynomial), and
`AddMonoidAlgebra` versions of it feed `Alternant.ct_orthonormal_of_weyl`.

Reference: I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, I.3.

The proof: the substitution `X_i ↦ X_j` has kernel exactly `(X_i - X_j)`, so `X_i - X_j` is
prime; an alternant is killed by that substitution; distinct pairs give non-associated primes,
so their product divides.
-/

namespace AlternantDvd

open MvPolynomial

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The substitution `X_i ↦ X_j`, other variables fixed. -/
noncomputable def subst (i j : Fin n) : MvPolynomial (Fin n) R →ₐ[R] MvPolynomial (Fin n) R :=
  aeval (Function.update X i (X j))

lemma subst_X (i j k : Fin n) :
    subst (R := R) i j (X k) = if k = i then X j else X k := by
  by_cases h : k = i
  · subst h; simp [subst]
  · simp [subst, h]

lemma sub_subst_mem (i j : Fin n) (f : MvPolynomial (Fin n) R) :
    f - subst i j f ∈ Ideal.span {(X i - X j : MvPolynomial (Fin n) R)} := by
  set I := Ideal.span {(X i - X j : MvPolynomial (Fin n) R)}
  have h : (Ideal.Quotient.mkₐ R I).comp (subst i j) = Ideal.Quotient.mkₐ R I := by
    apply MvPolynomial.algHom_ext
    intro k
    rw [AlgHom.comp_apply, subst_X]
    by_cases hk : k = i
    · rw [if_pos hk, hk, Ideal.Quotient.mkₐ_eq_mk]
      exact (Ideal.Quotient.eq.2 (Ideal.subset_span (Set.mem_singleton _))).symm
    · rw [if_neg hk]
  refine Ideal.Quotient.eq.1 ?_
  have := congrArg (fun φ => φ f) h
  simp only [AlgHom.comp_apply, Ideal.Quotient.mkₐ_eq_mk] at this
  exact this.symm

lemma dvd_iff_subst_eq_zero (i j : Fin n) (f : MvPolynomial (Fin n) R) :
    (X i - X j : MvPolynomial (Fin n) R) ∣ f ↔ subst i j f = 0 := by
  constructor
  · rintro ⟨g, rfl⟩
    rw [map_mul, map_sub, subst_X, subst_X, if_pos rfl]
    by_cases hji : j = i
    · rw [if_pos hji, sub_self, zero_mul]
    · rw [if_neg hji, sub_self, zero_mul]
  · intro h
    have := sub_subst_mem i j f
    rw [h, sub_zero] at this
    exact Ideal.mem_span_singleton.1 this

/-- `X_i - X_j` is prime for `i ≠ j`: it generates the kernel of the substitution `X_i ↦ X_j`. -/
lemma prime_X_sub_X [IsDomain R] {i j : Fin n} (h : i ≠ j) :
    Prime (X i - X j : MvPolynomial (Fin n) R) := by
  have hne : (X i - X j : MvPolynomial (Fin n) R) ≠ 0 := fun h0 =>
    h (X_injective (sub_eq_zero.1 h0))
  rw [← Ideal.span_singleton_prime hne]
  have hk : Ideal.span {(X i - X j : MvPolynomial (Fin n) R)} = RingHom.ker (subst (R := R) i j) := by
    ext f
    rw [Ideal.mem_span_singleton, RingHom.mem_ker, dvd_iff_subst_eq_zero]
  rw [hk]
  exact RingHom.ker_isPrime _

lemma subst_rename_swap (i j : Fin n) (f : MvPolynomial (Fin n) R) :
    subst (R := R) i j (rename (Equiv.swap i j) f) = subst i j f := by
  have h : (subst (R := R) i j).comp (rename (Equiv.swap i j)) = subst i j := by
    apply MvPolynomial.algHom_ext
    intro k
    rw [AlgHom.comp_apply, rename_X, subst_X, subst_X]
    by_cases hki : k = i
    · rw [hki, Equiv.swap_apply_left, if_pos rfl]
      by_cases hji : j = i
      · rw [if_pos hji, hji]
      · rw [if_neg hji]
    · by_cases hkj : k = j
      · rw [hkj, Equiv.swap_apply_right, if_pos rfl, if_neg (fun h => hki (hkj.trans h))]
      · rw [Equiv.swap_apply_of_ne_of_ne hki hkj]
  exact congrArg (fun φ => φ f) h

/-- A polynomial negated by the transposition `(i j)` is divisible by `X_i - X_j`. -/
lemma dvd_of_rename_swap_eq_neg [IsDomain R] [CharZero R] (i j : Fin n)
    (f : MvPolynomial (Fin n) R) (hf : rename (Equiv.swap i j) f = -f) :
    (X i - X j : MvPolynomial (Fin n) R) ∣ f := by
  rw [dvd_iff_subst_eq_zero]
  have h := subst_rename_swap (R := R) i j f
  rw [hf, map_neg] at h
  have h2 : (2 : MvPolynomial (Fin n) R) * subst i j f = 0 := by
    rw [two_mul]
    nth_rewrite 1 [← h]
    exact neg_add_cancel _
  have h2ne : (2 : MvPolynomial (Fin n) R) ≠ 0 := by
    intro h0
    have hc : (C 2 : MvPolynomial (Fin n) R) = C 0 := by
      rw [map_zero, ← h0]
      exact map_ofNat C 2
    exact two_ne_zero (C_injective (Fin n) R hc)
  rcases mul_eq_zero.1 h2 with h3 | h3
  · exact absurd h3 h2ne
  · exact h3

/-- Pairwise non-dividing primes that each divide `f` have product dividing `f`. -/
lemma prod_dvd_of_prime {ι M : Type*} [CommMonoidWithZero M] [DecidableEq ι]
    (s : Finset ι) (p : ι → M) (hp : ∀ a ∈ s, Prime (p a))
    (hne : ∀ a ∈ s, ∀ b ∈ s, p a ∣ p b → a = b) (f : M) (hf : ∀ a ∈ s, p a ∣ f) :
    ∏ a ∈ s, p a ∣ f := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.prod_insert ha]
    obtain ⟨r, hr⟩ := ih (fun b hb => hp b (Finset.mem_insert_of_mem hb))
      (fun b hb c hc => hne b (Finset.mem_insert_of_mem hb) c (Finset.mem_insert_of_mem hc))
      (fun b hb => hf b (Finset.mem_insert_of_mem hb))
    have hpa := hp a (Finset.mem_insert_self a s)
    have hdiv : p a ∣ (∏ b ∈ s, p b) * r := hr ▸ hf a (Finset.mem_insert_self a s)
    rcases hpa.dvd_or_dvd hdiv with h | h
    · obtain ⟨b, hb, hab⟩ := (hpa.dvd_finset_prod_iff p).1 h
      have := hne a (Finset.mem_insert_self a s) b (Finset.mem_insert_of_mem hb) hab
      exact absurd (this ▸ hb) ha
    · obtain ⟨t, rfl⟩ := h
      exact ⟨t, by rw [hr, mul_left_comm, mul_assoc]⟩

/-- The polynomial alternant `∑_σ sgn σ ∏_i X_{σ i} ^ α_i`. -/
noncomputable def alt (α : Fin n → ℕ) : MvPolynomial (Fin n) R :=
  ∑ σ : Equiv.Perm (Fin n),
    ((Equiv.Perm.sign σ : ℤ) : MvPolynomial (Fin n) R) * ∏ i, (X (σ i)) ^ α i

lemma sign_cast_mul_self (σ : Equiv.Perm (Fin n)) :
    ((Equiv.Perm.sign σ : ℤ) : MvPolynomial (Fin n) R) *
      ((Equiv.Perm.sign σ : ℤ) : MvPolynomial (Fin n) R) = 1 := by
  rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]
  simp

lemma rename_alt (τ : Equiv.Perm (Fin n)) (α : Fin n → ℕ) :
    rename τ (alt (R := R) α) = ((Equiv.Perm.sign τ : ℤ) : MvPolynomial (Fin n) R) * alt α := by
  unfold alt
  rw [map_sum, Finset.mul_sum]
  conv_rhs => rw [← Equiv.sum_comp (Equiv.mulLeft τ)]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [map_mul, map_intCast, map_prod]
  simp only [map_pow, rename_X, Equiv.coe_mulLeft, Equiv.Perm.mul_apply, Equiv.Perm.sign_mul,
    Units.val_mul, Int.cast_mul]
  rw [← mul_assoc, ← mul_assoc, sign_cast_mul_self, one_mul]

/-- The Vandermonde product `∏_{i<j} (X_j - X_i)` divides every polynomial that each
transposition of the variables negates. -/
theorem vandermonde_dvd_of_swap_eq_neg [IsDomain R] [CharZero R] (f : MvPolynomial (Fin n) R)
    (hf : ∀ i j : Fin n, i ≠ j → rename (Equiv.swap i j) f = -f) :
    (∏ i : Fin n, ∏ j ∈ Finset.Ioi i, (X j - X i : MvPolynomial (Fin n) R)) ∣ f := by
  set s := (Finset.univ ×ˢ Finset.univ).filter (fun q : Fin n × Fin n => q.1 < q.2)
  have hprod : (∏ i : Fin n, ∏ j ∈ Finset.Ioi i, (X j - X i : MvPolynomial (Fin n) R)) =
      ∏ q ∈ s, (X q.2 - X q.1 : MvPolynomial (Fin n) R) := by
    rw [Finset.prod_filter, Finset.prod_product]
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [← Finset.filter_lt_eq_Ioi, Finset.prod_filter]
  rw [hprod]
  have mem : ∀ q, q ∈ s ↔ q.1 < q.2 := fun q => by simp [s]
  refine prod_dvd_of_prime s _ (fun q hq => prime_X_sub_X (ne_of_gt ((mem q).1 hq))) ?_ _ ?_
  · rintro ⟨i, j⟩ ha ⟨k, l⟩ hb hdvd
    have ha' := (mem _).1 ha
    have hb' := (mem _).1 hb
    simp only at ha' hb' hdvd
    rw [dvd_iff_subst_eq_zero, map_sub, subst_X, subst_X, sub_eq_zero] at hdvd
    by_cases hl : l = j
    · by_cases hk : k = j
      · exact absurd (hk.trans hl.symm ▸ hb') (lt_irrefl _)
      · rw [if_pos hl, if_neg hk] at hdvd
        have := X_injective hdvd
        rw [this, hl]
    · by_cases hk : k = j
      · rw [if_neg hl, if_pos hk] at hdvd
        have := X_injective hdvd
        exact absurd (lt_trans (hk ▸ hb') (this ▸ ha')) (lt_irrefl _)
      · rw [if_neg hl, if_neg hk] at hdvd
        exact absurd ((X_injective hdvd) ▸ hb') (lt_irrefl _)
  · intro q hq
    have hlt := (mem q).1 hq
    exact dvd_of_rename_swap_eq_neg q.2 q.1 _ (hf _ _ (ne_of_gt hlt))

/-- **Divisibility half of the Weyl character formula for `U(n)`.** The Vandermonde product
`∏_{i<j} (X_j - X_i)` (Mathlib's `det_vandermonde`) divides every polynomial alternant. -/
theorem vandermonde_dvd_alt [IsDomain R] [CharZero R] (α : Fin n → ℕ) :
    (∏ i : Fin n, ∏ j ∈ Finset.Ioi i, (X j - X i : MvPolynomial (Fin n) R)) ∣ alt α := by
  refine vandermonde_dvd_of_swap_eq_neg _ fun i j hij => ?_
  rw [rename_alt, Equiv.Perm.sign_swap hij]
  simp

end AlternantDvd
