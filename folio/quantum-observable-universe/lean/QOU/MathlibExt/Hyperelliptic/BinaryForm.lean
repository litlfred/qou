import BraidKnotOctonion.HyperellipticZ5Uniqueness
import QOU.MathlibExt.Hyperelliptic.Genus

/-!
# From `f(x)` to the binary form `F(x, z)` of degree `2g + 2`

`dehom F = F(x, 1)`.  Two forms of degree `n` with the same dehomogenisation are equal, and
over an algebraically closed field a squarefree `f` with `deg f ≤ n ≤ deg f + 1` is
`F(x, 1)` for a squarefree form `F` of degree `n`: the product of the linear forms
`x - r z` over the roots, times `z` when `n = deg f + 1`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace RiemannRoch.Hyperelliptic

open MvPolynomial BraidKnotOctonion.HyperellipticZ5

variable {k : Type*} [Field k]

/-- `F(x, z) ↦ F(x, 1)`. -/
noncomputable def dehom : MvPolynomial (Fin 2) k →ₐ[k] Polynomial k :=
  aeval ![Polynomial.X, 1]

theorem dehom_sum (n : ℕ) (c : ℕ → k) :
    dehom (∑ i ∈ Finset.range (n + 1), C (c i) * X 0 ^ i * X 1 ^ (n - i)) =
      ∑ i ∈ Finset.range (n + 1), Polynomial.C (c i) * Polynomial.X ^ i := by
  simp [dehom, map_sum, algebraMap_eq]

theorem coeff_dehom_sum (n : ℕ) (c : ℕ → k) {j : ℕ} (hj : j ≤ n) :
    (dehom (∑ i ∈ Finset.range (n + 1), C (c i) * X 0 ^ i * X 1 ^ (n - i))).coeff j = c j := by
  rw [dehom_sum]
  simp [Polynomial.finset_sum_coeff, Polynomial.coeff_X_pow, Nat.lt_succ_iff, hj]

/-- **A binary form is determined by its dehomogenisation.** -/
theorem eq_of_dehom_eq {n : ℕ} {F G : MvPolynomial (Fin 2) k} (hF : F.IsHomogeneous n)
    (hG : G.IsHomogeneous n) (h : dehom F = dehom G) : F = G := by
  obtain ⟨c, rfl⟩ := exists_coeff hF
  obtain ⟨c', rfl⟩ := exists_coeff hG
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i ≤ n := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
  have := congrArg (Polynomial.coeff · i) h
  simp only [coeff_dehom_sum _ _ hi'] at this
  rw [this]

/-- `x - r z`. -/
noncomputable def lin (r : k) : MvPolynomial (Fin 2) k := X 0 - C r * X 1

theorem lin_eq (r : k) : lin r = subst 1 (-r) 0 1 (X 0) := by
  simp [lin, sub_eq_add_neg]

theorem shear_inv (r : k) (F : MvPolynomial (Fin 2) k) :
    subst 1 r 0 1 (subst 1 (-r) 0 1 F) = F := by
  rw [subst_subst]; convert subst_one F using 2 <;> ring

/-- The shear `x ↦ x - r z` as a ring automorphism. -/
noncomputable def shear (r : k) : MvPolynomial (Fin 2) k ≃* MvPolynomial (Fin 2) k where
  toFun := subst 1 (-r) 0 1
  invFun := subst 1 r 0 1
  left_inv := shear_inv r
  right_inv F := by simpa using shear_inv (-r) F
  map_mul' := map_mul _

theorem prime_lin (r : k) : Prime (lin r) := by
  rw [lin_eq]
  exact (MulEquiv.prime_iff (shear r)).2 (prime_X 0)

theorem eval_lin (r x z : k) : eval ![x, z] (lin r) = x - r * z := by simp [lin]

/-- If `p ∣ q` and `p` vanishes at a point, so does `q`. -/
theorem eval_eq_zero_of_dvd {p q : MvPolynomial (Fin 2) k} (h : p ∣ q) (v : Fin 2 → k)
    (hp : eval v p = 0) : eval v q = 0 := by
  obtain ⟨t, rfl⟩ := h; simp [hp]

theorem isRelPrime_of_not_dvd {p q : MvPolynomial (Fin 2) k} (hp : Irreducible p)
    (h : ¬ p ∣ q) : IsRelPrime p q := by
  intro d hd hdq
  obtain ⟨e, he⟩ := hd
  rcases hp.isUnit_or_isUnit he with hu | hu
  · exact hu
  · have hpd : p ∣ d := ⟨↑hu.unit⁻¹, by rw [he, mul_assoc, IsUnit.mul_val_inv, mul_one]⟩
    exact absurd (hpd.trans hdq) h

section Roots

variable [DecidableEq k]

open Polynomial in
theorem nodup_roots_of_squarefree {f : k[X]} (hf : f ≠ 0) (hsf : Squarefree f) :
    f.roots.Nodup := by
  rw [Multiset.nodup_iff_count_le_one]
  intro r
  rw [count_roots]
  by_contra h
  push_neg at h
  have h2 : (Polynomial.X - Polynomial.C r) ^ 2 ∣ f := (le_rootMultiplicity_iff hf).1 h
  exact not_isUnit_X_sub_C r (hsf _ (by rwa [sq] at h2))

/-- The product of `x - r z` over distinct `r` is squarefree, and prime to `z`. -/
theorem squarefree_prod_lin (s : Finset k) : Squarefree (∏ r ∈ s, lin r) := by
  refine Finset.squarefree_prod_of_pairwise_isCoprime (fun r _ t _ hrt => ?_)
    (fun r _ => (prime_lin r).irreducible.squarefree)
  refine isRelPrime_of_not_dvd (prime_lin r).irreducible fun hd => hrt ?_
  have := eval_eq_zero_of_dvd hd ![r, 1] (by simp [eval_lin])
  rw [eval_lin] at this
  linear_combination this

theorem isRelPrime_X_one_prod_lin (s : Finset k) :
    IsRelPrime (X 1 : MvPolynomial (Fin 2) k) (∏ r ∈ s, lin r) := by
  refine IsRelPrime.prod_right fun r _ => isRelPrime_of_not_dvd (prime_X 1).irreducible
    fun hd => ?_
  have := eval_eq_zero_of_dvd hd ![1, 0] (by simp)
  simp [eval_lin] at this

/-- **A squarefree polynomial is the dehomogenisation of a squarefree form** of any degree
`n` with `deg f ≤ n ≤ deg f + 1`, over an algebraically closed field. -/
theorem exists_form [IsAlgClosed k] {f : Polynomial k} (hf : f ≠ 0) (hsf : Squarefree f)
    {n : ℕ} (hn1 : f.natDegree ≤ n) (hn2 : n ≤ f.natDegree + 1) :
    ∃ G : MvPolynomial (Fin 2) k, G.IsHomogeneous n ∧ Squarefree G ∧ dehom G = f := by
  have hcard : Multiset.card f.roots = f.natDegree :=
    (Polynomial.splits_iff_card_roots).1 (IsAlgClosed.splits f)
  have hnd := nodup_roots_of_squarefree hf hsf
  have hc : f.leadingCoeff ≠ 0 := Polynomial.leadingCoeff_ne_zero.2 hf
  have hcardF : f.roots.toFinset.card = f.natDegree := by
    rw [Multiset.toFinset_card_of_nodup hnd, hcard]
  refine ⟨C f.leadingCoeff * (X 1 ^ (n - f.natDegree) * ∏ r ∈ f.roots.toFinset, lin r),
    ?_, ?_, ?_⟩
  · have hP : (∏ r ∈ f.roots.toFinset, lin r).IsHomogeneous (∑ r ∈ f.roots.toFinset, 1) :=
      IsHomogeneous.prod _ _ _ fun r _ => by
        simpa [lin] using (isHomogeneous_X k 0).sub (isHomogeneous_C_mul_X _ _)
    rw [Finset.sum_const, smul_eq_mul, mul_one, hcardF] at hP
    have := (isHomogeneous_C (Fin 2) f.leadingCoeff).mul
      (((isHomogeneous_X k 1).pow (n - f.natDegree)).mul hP)
    convert this using 1
    omega
  · rw [squarefree_mul_iff]
    have hu : IsUnit (C f.leadingCoeff : MvPolynomial (Fin 2) k) := (Ne.isUnit hc).map C
    refine ⟨fun d hd _ => isUnit_of_dvd_unit hd hu, hu.squarefree, ?_⟩
    obtain hm | hm : n - f.natDegree = 0 ∨ n - f.natDegree = 1 := by omega
    · rw [hm, pow_zero, one_mul]; exact squarefree_prod_lin _
    · rw [hm, pow_one, squarefree_mul_iff]
      exact ⟨isRelPrime_X_one_prod_lin _, (prime_X 1).irreducible.squarefree,
        squarefree_prod_lin _⟩
  · conv_rhs => rw [← Polynomial.C_leadingCoeff_mul_prod_multiset_X_sub_C hcard]
    simp only [map_mul, map_pow, map_prod, dehom, aeval_C, aeval_X, lin, map_sub,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, one_pow, one_mul,
      mul_one, Polynomial.algebraMap_eq]
    congr 1
    rw [Finset.prod_eq_multiset_prod, Multiset.toFinset_val, Multiset.dedup_eq_self.2 hnd]

end Roots

end RiemannRoch.Hyperelliptic
