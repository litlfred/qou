/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.LaurentCokernel
import Mathlib.LinearAlgebra.Dual.Lemmas

set_option autoImplicit false

/-!
# Sequences that solve a square system over the Laurent polynomials

A Laurent polynomial over a field `K` acts on the functions `ℤ → K`, where `T` is the shift `(T y) k = y (k - 1)`. For a square system of
rows with determinant `D ≠ 0`, the solutions have finite dimension over `K`, and this dimension is the span of `D`
(`LaurentSystem.finite`, `LaurentSystem.sub_le_finrank`).

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.LaurentSystem

open LaurentPolynomial Module

variable {K : Type*} [CommRing K] {ι : Type*} [Fintype ι]

/-- The value at `0` of a row applied to the functions `y`. -/
noncomputable def pair : (ι → ℤ → K) →ₗ[K] Dual K (ι → K[T;T⁻¹]) where
  toFun y := ∑ i, (Finsupp.linearCombination K fun k : ℤ => y i (-k)) ∘ₗ
    (AddMonoidAlgebra.coeffLinearEquiv K).toLinearMap ∘ₗ (LinearMap.proj (R := K) (φ := fun _ : ι => K[T;T⁻¹]) i)
  map_add' y z := by
    ext v
    simp only [LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.add_apply, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Finsupp.linearCombination_apply, Pi.add_apply, smul_add]
    exact Finsupp.sum_add
  map_smul' c y := by
    ext v
    simp only [LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.smul_apply, RingHom.id_apply, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Finsupp.linearCombination_apply, Pi.smul_apply, Finsupp.smul_sum, smul_comm c]

lemma pair_apply (y : ι → ℤ → K) (v : ι → K[T;T⁻¹]) :
    pair y v = ∑ i, Finsupp.linearCombination K (fun k : ℤ => y i (-k)) (v i).coeff := by
  change (∑ i, _ : Dual K _) v = _
  rw [LinearMap.sum_apply]; rfl

variable [DecidableEq ι]

lemma pair_single (y : ι → ℤ → K) (i : ι) (k : ℤ) (c : K) : pair y (Pi.single i (C c * T k)) = c * y i (-k) := by
  rw [pair_apply, Finset.sum_eq_single i]
  · rw [Pi.single_eq_same, ← single_eq_C_mul_T, AddMonoidAlgebra.coeff_single]
    exact Finsupp.linearCombination_single K c k
  · intro j _ hj
    rw [Pi.single_eq_of_ne hj]; rfl
  · exact fun h => absurd (Finset.mem_univ _) h

lemma pair_single_T (y : ι → ℤ → K) (i : ι) (k : ℤ) : pair y (Pi.single i (T k)) = y i (-k) := by
  have := pair_single y i k 1
  rwa [map_one, one_mul, one_mul] at this

omit [Fintype ι] in
lemma ext_dual [Finite ι] {φ ψ : Dual K (ι → K[T;T⁻¹])} (h : ∀ i k, φ (Pi.single i (T k)) = ψ (Pi.single i (T k))) : φ = ψ := by
  refine LinearMap.pi_ext fun i f => ?_
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [Pi.single_add, map_add, map_add, hp, hq]
  | C_mul_T n a =>
    have : (Pi.single i (C a * T n) : ι → K[T;T⁻¹]) = a • (Pi.single i (T n) : ι → K[T;T⁻¹]) := by
      rw [← smul_eq_C_mul]; exact Pi.single_smul (f := fun _ : ι => K[T;T⁻¹]) i a (T n : K[T;T⁻¹])
    rw [this, map_smul, map_smul, h]

lemma pair_bijective : Function.Bijective (pair : (ι → ℤ → K) →ₗ[K] Dual K (ι → K[T;T⁻¹])) := by
  constructor
  · intro y z h
    funext i k
    have := congrArg (fun φ => φ (Pi.single i (T (-k)))) h
    simpa only [pair_single_T, neg_neg] using this
  · intro φ
    exact ⟨fun i k => φ (Pi.single i (T (-k))), ext_dual fun i k => by rw [pair_single_T, neg_neg]⟩

/-- **The solutions** of the system with rows `r`. -/
noncomputable def sol (r : ι → ι → K[T;T⁻¹]) : Submodule K (ι → ℤ → K) :=
  ((Submodule.span K[T;T⁻¹] (Set.range r)).restrictScalars K).dualAnnihilator.comap pair

omit [DecidableEq ι] in
lemma mem_sol {r : ι → ι → K[T;T⁻¹]} {y : ι → ℤ → K} : y ∈ sol r ↔ ∀ i n, pair y ((T n : K[T;T⁻¹]) • r i) = 0 := by
  rw [sol, Submodule.mem_comap, Submodule.mem_dualAnnihilator]
  constructor
  · exact fun h i n => h _ (Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_range_self i)))
  · intro h v hv
    suffices ∀ a : K[T;T⁻¹], pair y (a • v) = 0 by have := this 1; rwa [one_smul] at this
    refine Submodule.span_induction (p := fun v _ => ∀ a : K[T;T⁻¹], pair y (a • v) = 0) ?_ ?_ ?_ ?_ hv
    · intro _ h' a
      obtain ⟨i, rfl⟩ := Set.mem_range.1 h'
      induction a using LaurentPolynomial.induction_on' with
      | add p q hp hq => rw [add_smul, map_add, hp, hq, add_zero]
      | C_mul_T n a => rw [← smul_eq_C_mul, smul_assoc, map_smul, h, smul_zero]
    · exact fun a => by rw [smul_zero, map_zero]
    · exact fun u w _ _ hu hw a => by rw [smul_add, map_add, hu, hw, add_zero]
    · exact fun b u _ hu a => by rw [smul_smul]; exact hu _

/-- The solutions are the dual space of the cokernel. -/
noncomputable def solEquiv (r : ι → ι → K[T;T⁻¹]) :
    sol r ≃ₗ[K] Dual K ((ι → K[T;T⁻¹]) ⧸ Submodule.span K[T;T⁻¹] (Set.range r)) :=
  ((LinearEquiv.ofBijective pair pair_bijective).ofSubmodule' _).trans
    ((Submodule.dualQuotEquivDualAnnihilator _).symm.trans
      (Submodule.Quotient.restrictScalarsEquiv K (Submodule.span K[T;T⁻¹] (Set.range r))).symm.dualMap)

section Field

/- A field is needed from here: over `ℤ` the determinant `2 * T 1 - 1` has span `1`, and `2 * y (k + 1) = y k` has only the solution `0`. -/
variable {K : Type*} [Field K]

/-- The solutions have finite dimension if the determinant is not `0`. -/
theorem finite (r : ι → ι → K[T;T⁻¹]) (hD : (Pi.basisFun K[T;T⁻¹] ι).det r ≠ 0) : Module.Finite K (sol r) := by
  haveI := (LaurentCokernel.finrank_quotient r hD).1
  exact Module.Finite.equiv (solEquiv r).symm

/-- **The span of the determinant** is at most the dimension of the space of solutions. -/
theorem sub_le_finrank (r : ι → ι → K[T;T⁻¹]) {m n : ℤ} (hm : ((Pi.basisFun K[T;T⁻¹] ι).det r).coeff m ≠ 0)
    (hn : ((Pi.basisFun K[T;T⁻¹] ι).det r).coeff n ≠ 0) : n - m ≤ finrank K (sol r) := by
  haveI := (LaurentCokernel.finrank_quotient r fun h => hm (by rw [h]; rfl)).1
  rw [(solEquiv r).finrank_eq, Subspace.dual_finrank_eq]
  exact LaurentCokernel.le_finrank_quotient r hm hn

end Field

end MathlibExt.LaurentSystem
