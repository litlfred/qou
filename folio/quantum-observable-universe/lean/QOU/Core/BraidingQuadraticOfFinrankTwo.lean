/-
# A non-scalar element of a 2-dimensional algebra satisfies a monic quadratic

**What this replaces, and what it does not.** `braiding-eigenvalue-extraction.lean` carries
`axiom spectral_decomposition_of_braiding`, whose three hypotheses are bare, unused `Prop`s and
whose conclusion (`∃ λ₊ λ₋, λ₊ ≠ 0 ∧ λ₋ ≠ 0 ∧ λ₊·λ₋ = −1`) never mentions the braiding: it is a
statement about two scalars, true for any ring with `−1`, and says nothing about `β_{V,V}`
(red-team report A, row 1c). That axiom is NOT deleted or edited here.

This module proves the statement the axiom was meant to carry, with the braiding in it:

* `exists_quadratic_of_finrank_eq_two` — if `A` is an algebra over a commutative ring `R`, free of
  rank 2 (the case `A = End(V ⊗ V)` for a semisimple category in which `V ⊗ V` has two
  non-isomorphic simple summands, e.g. `S²V ⊕ Λ²V`, Kassel 1995 Ch. VIII), then every `β ∈ A` has
  `β² = a·β + b` for some `a b : R`.
* `sq_eq_of_eigen` — every eigenvalue `λ` of `β` on any `A`-module satisfies `λ² = a·λ + b`.
* `sum_and_prod_of_two_eigen` — two eigenvalues whose difference is not a zero divisor have `λ₁ + λ₂ = a` and
  `λ₁·λ₂ = −b`.
* `prod_eigen_eq_neg_one_iff` — so `λ₁·λ₂ = −1` holds **iff `b = 1`**.

**Scope, stated plainly.** The product `−1` is not derived. It is the normalisation `b = 1`, and
rescaling `β ↦ c·β` (`c ≠ 0`) changes `b` to `c²·b`, so it is a choice of scale available exactly
when `b` is a nonzero square. Semisimplicity and `finrank = 2` are hypotheses, not consequences of
the QOU axioms. Generic commutative ring `R`; no ordering, no `ℝ`.

References: Kassel (1995) `[kassel1995]` Ch. VIII and XIII.
-/
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Charpoly.Basic

set_option autoImplicit false

namespace QOU.Core.BraidingQuadratic

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Quadratic relation.** In an `R`-algebra that is free of rank 2, every element satisfies
`β² = a·β + b` for some `a b : R`. This is Cayley–Hamilton for left multiplication by `β`, so it
holds over any commutative ring and for scalars too. -/
theorem exists_quadratic_of_finrank_eq_two [Module.Free R A] [Module.Finite R A]
    (h2 : Module.finrank R A = 2) (β : A) :
    ∃ a b : R, β ^ 2 = a • β + algebraMap R A b := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI : Subsingleton A := Module.subsingleton R A
    exact ⟨0, 0, Subsingleton.elim _ _⟩
  set p := (Algebra.lmul R A β).charpoly with hp
  have hdeg : p.natDegree = 2 := by rw [hp, LinearMap.charpoly_natDegree, h2]
  have hmon : p.coeff 2 = 1 := by
    have := (Algebra.lmul R A β).charpoly_monic
    rwa [Polynomial.Monic, Polynomial.leadingCoeff, ← hp, hdeg] at this
  have h0 : Polynomial.aeval β p = 0 := by
    have h := LinearMap.aeval_self_charpoly (Algebra.lmul R A β)
    rw [← hp, Polynomial.aeval_algHom_apply] at h
    simpa using congrArg (fun f : Module.End R A => f 1) h
  rw [Polynomial.aeval_eq_sum_range, hdeg] at h0
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, hmon, pow_zero, pow_one, one_smul,
    zero_add] at h0
  refine ⟨-p.coeff 1, -p.coeff 0, ?_⟩
  rw [Algebra.algebraMap_eq_smul_one, neg_smul, neg_smul, ← sub_eq_zero, ← h0]
  abel

section Eigen

variable {M : Type*} [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]

/-- Every eigenvalue of `β` on an `A`-module is a root of the quadratic. -/
theorem sq_eq_of_eigen [NoZeroSMulDivisors R M] {β : A} {a b : R} (hq : β ^ 2 = a • β + algebraMap R A b)
    {v : M} (hv : v ≠ 0) {lam : R} (hev : β • v = lam • v) :
    lam ^ 2 = a * lam + b := by
  have hcomm : β • (lam • v) = lam • (β • v) := by
    rw [← algebraMap_smul A lam v, ← algebraMap_smul A lam (β • v), smul_smul, smul_smul,
      Algebra.commutes]
  have hL : (β ^ 2) • v = (lam ^ 2) • v := by
    rw [pow_two, mul_smul, hev, hcomm, hev, smul_smul, pow_two]
  have hR : (a • β + algebraMap R A b) • v = (a * lam + b) • v := by
    rw [add_smul, smul_assoc, hev, smul_smul, algebraMap_smul, add_smul]
  rw [hq, hR] at hL
  have h0 : (lam ^ 2 - (a * lam + b)) • v = 0 := by rw [sub_smul, hL, sub_self]
  exact (sub_eq_zero.mp ((smul_eq_zero.mp h0).resolve_right hv))

end Eigen

/-- **Vieta for two distinct roots.** -/
theorem sum_and_prod_of_two_eigen {a b l₁ l₂ : R} (hne : l₁ - l₂ ∈ nonZeroDivisors R)
    (h₁ : l₁ ^ 2 = a * l₁ + b) (h₂ : l₂ ^ 2 = a * l₂ + b) :
    l₁ + l₂ = a ∧ l₁ * l₂ = -b := by
  have hsum : l₁ + l₂ = a := by
    have h : (l₁ - l₂) * (l₁ + l₂ - a) = 0 := by linear_combination h₁ - h₂
    have := (mul_left_mem_nonZeroDivisors_eq_zero_iff hne).mp h
    linear_combination this
  exact ⟨hsum, by linear_combination l₁ * hsum - h₁⟩

/-- **The product `−1` is exactly the normalisation `b = 1`.** -/
theorem prod_eigen_eq_neg_one_iff {a b l₁ l₂ : R} (hne : l₁ - l₂ ∈ nonZeroDivisors R)
    (h₁ : l₁ ^ 2 = a * l₁ + b) (h₂ : l₂ ^ 2 = a * l₂ + b) :
    l₁ * l₂ = -1 ↔ b = 1 := by
  rw [(sum_and_prod_of_two_eigen hne h₁ h₂).2, neg_inj]

/-- Rescaling `β ↦ c·β` rescales the constant term by `c²`. -/
theorem quadratic_smul {β : A} {a b : R} (hq : β ^ 2 = a • β + algebraMap R A b) (c : R) :
    (c • β) ^ 2 = (c * a) • (c • β) + algebraMap R A (c ^ 2 * b) := by
  rw [smul_pow, hq, smul_add, smul_smul, smul_smul, map_mul, ← Algebra.smul_def,
    show c ^ 2 * a = c * a * c by ring]

end QOU.Core.BraidingQuadratic
