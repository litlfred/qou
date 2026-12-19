/-
# A non-scalar element of a 2-dimensional algebra satisfies a monic quadratic

**What this replaces, and what it does not.** `braiding-eigenvalue-extraction.lean` carries
`axiom spectral_decomposition_of_braiding`, whose three hypotheses are bare, unused `Prop`s and
whose conclusion (`∃ λ₊ λ₋, λ₊ ≠ 0 ∧ λ₋ ≠ 0 ∧ λ₊·λ₋ = −1`) never mentions the braiding: it is a
statement about two scalars, true for any ring with `−1`, and says nothing about `β_{V,V}`
(red-team report A, row 1c). That axiom is NOT deleted or edited here.

This module proves the statement the axiom was meant to carry, with the braiding in it:

* `exists_quadratic_of_finrank_eq_two` — if `A` is an algebra over a field `R` with
  `finrank R A = 2` (the case `A = End(V ⊗ V)` for a semisimple category in which `V ⊗ V` has two
  non-isomorphic simple summands, e.g. `S²V ⊕ Λ²V`, Kassel 1995 Ch. VIII), and `β ∈ A` is not a
  scalar, then `β² = a·β + b` for some `a b : R`.
* `sq_eq_of_eigen` — every eigenvalue `λ` of `β` on any `A`-module satisfies `λ² = a·λ + b`.
* `sum_and_prod_of_two_eigen` — two **distinct** eigenvalues have `λ₁ + λ₂ = a` and
  `λ₁·λ₂ = −b`.
* `prod_eigen_eq_neg_one_iff` — so `λ₁·λ₂ = −1` holds **iff `b = 1`**.

**Scope, stated plainly.** The product `−1` is not derived. It is the normalisation `b = 1`, and
rescaling `β ↦ c·β` (`c ≠ 0`) changes `b` to `c²·b`, so it is a choice of scale available exactly
when `b` is a nonzero square. Semisimplicity and `finrank = 2` are hypotheses, not consequences of
the QOU axioms. Generic field `R`; no ordering, no `ℝ`.

References: Kassel (1995) `[kassel1995]` Ch. VIII and XIII.
-/
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

namespace QOU.Core.BraidingQuadratic

variable {R A : Type*} [Field R] [Ring A] [Algebra R A]

/-- `1` and a non-scalar `β` are linearly independent. -/
theorem linearIndependent_one_of_not_scalar [Nontrivial A] (β : A)
    (hβ : β ∉ Set.range (algebraMap R A)) :
    LinearIndependent R ![(1 : A), β] := by
  rw [LinearIndependent.pair_iff]
  intro s t hst
  by_cases ht : t = 0
  · subst ht
    rw [zero_smul, add_zero] at hst
    exact ⟨(smul_eq_zero.mp hst).resolve_right one_ne_zero, rfl⟩
  · exfalso
    apply hβ
    refine ⟨-(t⁻¹ * s), ?_⟩
    have h2 : t • β = -(s • (1 : A)) := eq_neg_of_add_eq_zero_right hst
    calc algebraMap R A (-(t⁻¹ * s)) = t⁻¹ • -(s • (1 : A)) := by
          rw [Algebra.algebraMap_eq_smul_one, smul_neg, smul_smul, neg_smul]
      _ = t⁻¹ • (t • β) := by rw [h2]
      _ = β := by rw [smul_smul, inv_mul_cancel₀ ht, one_smul]

/-- **Quadratic relation.** In an `R`-algebra of dimension 2, every non-scalar element satisfies
`β² = a·β + b` for some `a b : R`. -/
theorem exists_quadratic_of_finrank_eq_two [FiniteDimensional R A]
    (h2 : Module.finrank R A = 2) (β : A) (hβ : β ∉ Set.range (algebraMap R A)) :
    ∃ a b : R, β ^ 2 = a • β + algebraMap R A b := by
  haveI : Nontrivial A := Module.nontrivial_of_finrank_pos (R := R) (by rw [h2]; norm_num)
  have hli := linearIndependent_one_of_not_scalar (R := R) β hβ
  have hspan : Submodule.span R (Set.range ![(1 : A), β]) = ⊤ :=
    hli.span_eq_top_of_card_eq_finrank (by simp [h2])
  have hmem : β ^ 2 ∈ Submodule.span R ({(1 : A), β} : Set A) := by
    have : Set.range ![(1 : A), β] = {(1 : A), β} := by
      rw [Matrix.range_cons, Matrix.range_cons, Matrix.range_empty, Set.union_empty,
        Set.singleton_union]
    rw [← this, hspan]
    exact Submodule.mem_top
  obtain ⟨c, d, hcd⟩ := Submodule.mem_span_pair.mp hmem
  exact ⟨d, c, by rw [← hcd, Algebra.algebraMap_eq_smul_one, add_comm]⟩

section Eigen

variable {M : Type*} [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]

/-- Every eigenvalue of `β` on an `A`-module is a root of the quadratic. -/
theorem sq_eq_of_eigen {β : A} {a b : R} (hq : β ^ 2 = a • β + algebraMap R A b)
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
theorem sum_and_prod_of_two_eigen {a b l₁ l₂ : R} (hne : l₁ ≠ l₂)
    (h₁ : l₁ ^ 2 = a * l₁ + b) (h₂ : l₂ ^ 2 = a * l₂ + b) :
    l₁ + l₂ = a ∧ l₁ * l₂ = -b := by
  have hsum : l₁ + l₂ = a := by
    have h : (l₁ - l₂) * (l₁ + l₂ - a) = 0 := by linear_combination h₁ - h₂
    have := (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr hne)
    linear_combination this
  exact ⟨hsum, by linear_combination l₁ * hsum - h₁⟩

/-- **The product `−1` is exactly the normalisation `b = 1`.** -/
theorem prod_eigen_eq_neg_one_iff {a b l₁ l₂ : R} (hne : l₁ ≠ l₂)
    (h₁ : l₁ ^ 2 = a * l₁ + b) (h₂ : l₂ ^ 2 = a * l₂ + b) :
    l₁ * l₂ = -1 ↔ b = 1 := by
  rw [(sum_and_prod_of_two_eigen hne h₁ h₂).2, neg_inj]

/-- Rescaling `β ↦ c·β` rescales the constant term by `c²`. -/
theorem quadratic_smul {β : A} {a b : R} (hq : β ^ 2 = a • β + algebraMap R A b) (c : R) :
    (c • β) ^ 2 = (c * a) • (c • β) + algebraMap R A (c ^ 2 * b) := by
  rw [smul_pow, hq, smul_add, smul_smul, smul_smul, map_mul, ← Algebra.smul_def,
    show c ^ 2 * a = c * a * c by ring]

end QOU.Core.BraidingQuadratic
