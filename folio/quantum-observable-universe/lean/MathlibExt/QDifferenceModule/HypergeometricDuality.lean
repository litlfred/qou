/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.RingTheory.OrzechProperty
import Mathlib.RingTheory.FiniteType
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

set_option autoImplicit false

/-!
# The self-duality of the `q`-hypergeometric equation

The equation is `∏ (1 - q⁻¹ b_j Φ) y = t ∏ (1 - a_i Φ) y`, with `b_0 = q`, over any commutative
ring `K` with an automorphism `t ↦ q t`.

* `IsCyclicSolution`: a solution whose transforms span the module;
* `companionRow`, `hypCoeff`: the companion matrix of the equation;
* `exists_selfDuality`: an invertible matrix `Q` with `A(t, q)ᵀ Q(q t) = Q(t) A(q t, q⁻¹)`. It
  exists as soon as `t`, `1 - t`, `a_i - 1`, `a_i - b_j`, `a_i - q⁻¹ b_j` and the elements
  `∏ b_j - q^k t ∏ a_i` are units. The matrix acts on the solutions in every module.

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1, equation (118).
-/

namespace MathlibExt.QDifference

open Polynomial Finset

variable {R K : Type*} [CommRing R] [CommRing K] [Algebra R K]

section Moves

variable {N : Type*} [AddCommGroup N] [Module R N] [Module K N] [IsScalarTower R K N]

/-- the span of all transforms of `v` -/
def orbitSpan (K : Type*) [CommRing K] [Module K N] (Φ : N →ₗ[R] N) (v : N) : Submodule K N :=
  Submodule.span K (Set.range fun i : ℕ => (Φ ^ i) v)

/-- `v` solves `B(Φ) v = t A(Φ) v`, and its transforms span the module. -/
structure IsCyclicSolution (Φ : N →ₗ[R] N) (t : K) (A B : R[X]) (v : N) : Prop where
  eq : aeval Φ B v = t • aeval Φ A v
  span : orbitSpan K Φ v = ⊤

theorem aeval_mem_orbitSpan (Φ : N →ₗ[R] N) (g : R[X]) (v : N) :
    aeval Φ g v ∈ orbitSpan K Φ v := by
  rw [aeval_eq_sum_range, LinearMap.sum_apply]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [LinearMap.smul_apply, ← algebraMap_smul K]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)

variable {τ : K ≃ₐ[R] K} {Φ : N →ₗ[R] N} (hΦ : ∀ (k : K) x, Φ (k • x) = τ k • Φ x)
include hΦ

omit [IsScalarTower R K N] in
theorem map_orbitSpan {v x : N} (hx : x ∈ orbitSpan K Φ v) : Φ x ∈ orbitSpan K Φ v := by
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨i, rfl⟩
    exact Submodule.subset_span ⟨i + 1, by simp only [pow_succ', Module.End.mul_apply]⟩
  · rw [map_zero]; exact Submodule.zero_mem _
  · intro x y _ _ hx hy; rw [map_add]; exact Submodule.add_mem _ hx hy
  · intro k x _ hx; rw [hΦ]; exact Submodule.smul_mem _ _ hx

omit [IsScalarTower R K N] in
theorem orbitSpan_eq_top {v w : N} (hv : orbitSpan K Φ v = ⊤) (h : v ∈ orbitSpan K Φ w) :
    orbitSpan K Φ w = ⊤ := by
  rw [← top_le_iff, ← hv, orbitSpan, Submodule.span_le]
  rintro _ ⟨i, rfl⟩
  induction i with
  | zero => simpa using h
  | succ i ih =>
    simp only [pow_succ', Module.End.mul_apply]
    exact map_orbitSpan hΦ ih

variable {p : R} {t : K} (ht : τ t = p • t)
include ht

/-- A linear factor moves past `t`. -/
theorem factor_smul (x : R) (v : N) :
    aeval Φ (1 - C x * X) (t • v) = t • aeval Φ (1 - C (p * x) * X) v := by
  simp only [map_sub, map_one, map_mul, aeval_C, aeval_X, LinearMap.sub_apply,
    Module.End.one_apply, Module.End.mul_apply, Module.algebraMap_end_apply, hΦ, ht, smul_sub]
  congr 1
  rw [smul_assoc, smul_comm t p, smul_comm t x, smul_comm x p]

omit [Algebra R K] hΦ ht [IsScalarTower R K N] [Module K N] [CommRing K] [AddCommGroup N]
  [Module R N] in
/-- The remainder of a product of linear factors modulo `1 - x X`. -/
theorem dvd_prod_sub {ι : Type*} (s : Finset ι) (β : ι → R) (x : R) :
    (1 - C x * X : R[X]) ∣ C (x ^ s.card) * ∏ j ∈ s, (1 - C (β j) * X)
      - C (∏ j ∈ s, (x - β j)) := by
  induction s using Finset.cons_induction with
  | empty => simp
  | cons j s hj ih =>
    obtain ⟨g, hg⟩ := ih
    refine ⟨C (x - β j) * g + C (β j) * (C (x ^ s.card) * ∏ j ∈ s, (1 - C (β j) * X)), ?_⟩
    rw [prod_cons, prod_cons, card_cons, pow_succ]
    simp only [map_mul, map_sub] at hg ⊢
    linear_combination (C x - C (β j)) * hg

omit [CommRing K] [Algebra R K] [Module K N] [IsScalarTower R K N] hΦ ht in
theorem exists_remainder {ι : Type*} (s : Finset ι) (β : ι → R) (x : R) (Φ : N →ₗ[R] N) (v : N) :
    ∃ g : R[X], (∏ j ∈ s, (x - β j)) • v =
      x ^ s.card • aeval Φ (∏ j ∈ s, (1 - C (β j) * X)) v
        - aeval Φ g (aeval Φ (1 - C x * X) v) := by
  obtain ⟨g, hg⟩ := dvd_prod_sub s β x
  refine ⟨g, ?_⟩
  have h2 := congrArg (fun P => aeval Φ P v) hg
  try simp only at h2
  rw [mul_comm (1 - C x * X), map_mul, map_sub, map_mul, LinearMap.sub_apply, Module.End.mul_apply,
    Module.End.mul_apply, aeval_C, aeval_C, Module.algebraMap_end_apply,
    Module.algebraMap_end_apply] at h2
  rw [← h2, sub_sub_cancel]

/-- A numerator parameter is multiplied by `p`. -/
theorem shiftNum {ι : Type*} {s : Finset ι} {β : ι → R} {x : R} {A : R[X]} {v : N}
    (hx : IsUnit (∏ j ∈ s, (x - β j)))
    (hv : IsCyclicSolution Φ t (A * (1 - C x * X)) (∏ j ∈ s, (1 - C (β j) * X)) v) :
    IsCyclicSolution Φ t (A * (1 - C (p * x) * X)) (∏ j ∈ s, (1 - C (β j) * X))
      (aeval Φ (1 - C x * X) v) := by
  have h1 : aeval Φ (∏ j ∈ s, (1 - C (β j) * X)) v = t • aeval Φ A (aeval Φ (1 - C x * X) v) := by
    rw [hv.eq, map_mul, Module.End.mul_apply]
  refine ⟨?_, orbitSpan_eq_top hΦ hv.span ?_⟩
  · rw [← Module.End.mul_apply, ← map_mul, mul_comm, map_mul, Module.End.mul_apply, h1,
      factor_smul hΦ ht, mul_comm A, map_mul (aeval Φ) _ A, Module.End.mul_apply]
  · obtain ⟨g, hg⟩ := exists_remainder s β x Φ v
    obtain ⟨u, hu⟩ := hx
    have h3 : (↑u⁻¹ : R) • (∏ j ∈ s, (x - β j)) • v = v := by
      rw [← hu, smul_smul, Units.inv_mul, one_smul]
    suffices h : (↑u⁻¹ : R) • (∏ j ∈ s, (x - β j)) • v ∈
        orbitSpan K Φ (aeval Φ (1 - C x * X) v) by rwa [h3] at h
    rw [hg, h1, ← algebraMap_smul K, ← algebraMap_smul K (x ^ _)]
    exact Submodule.smul_mem _ _ (Submodule.sub_mem _ (Submodule.smul_mem _ _
      (Submodule.smul_mem _ _ (aeval_mem_orbitSpan _ _ _))) (aeval_mem_orbitSpan _ _ _))

/-- A denominator parameter is divided by `p`. -/
theorem shiftDen {ι : Type*} {s : Finset ι} {α : ι → R} {y : R} {B : R[X]} {v : N}
    (hu : IsUnit t) (hy : IsUnit (∏ j ∈ s, (p * y - α j)))
    (hv : IsCyclicSolution Φ t (∏ j ∈ s, (1 - C (α j) * X)) (B * (1 - C (p * y) * X)) v) :
    IsCyclicSolution Φ t (∏ j ∈ s, (1 - C (α j) * X)) (B * (1 - C y * X))
      (aeval Φ (1 - C (p * y) * X) v) := by
  have h1 : aeval Φ B (aeval Φ (1 - C (p * y) * X) v) = t • aeval Φ (∏ j ∈ s, (1 - C (α j) * X)) v
    := by rw [← hv.eq, map_mul (aeval Φ) B, Module.End.mul_apply]
  refine ⟨?_, orbitSpan_eq_top hΦ hv.span ?_⟩
  · rw [mul_comm B, map_mul, Module.End.mul_apply, h1, factor_smul hΦ ht, ← Module.End.mul_apply,
      ← Module.End.mul_apply, ← map_mul, ← map_mul, mul_comm]
  · obtain ⟨g, hg⟩ := exists_remainder s α (p * y) Φ v
    obtain ⟨u, hu'⟩ := hy
    obtain ⟨w, rfl⟩ := hu
    have h3 : (↑w⁻¹ : K) • (↑u⁻¹ : R) • (w : K) • (∏ j ∈ s, (p * y - α j)) • v = v := by
      rw [← hu', smul_comm (w : K), smul_smul (↑u⁻¹ : R), Units.inv_mul, one_smul, smul_smul,
        Units.inv_mul, one_smul]
    suffices h : (↑w⁻¹ : K) • (↑u⁻¹ : R) • (w : K) • (∏ j ∈ s, (p * y - α j)) • v ∈
        orbitSpan K Φ (aeval Φ (1 - C (p * y) * X) v) by rwa [h3] at h
    rw [hg, smul_sub, smul_comm (w : K), ← h1, ← algebraMap_smul K (↑u⁻¹ : R),
      ← algebraMap_smul K ((p * y) ^ _)]
    exact Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (Submodule.sub_mem _
      (Submodule.smul_mem _ _ (aeval_mem_orbitSpan _ _ _))
      (Submodule.smul_mem _ _ (aeval_mem_orbitSpan _ _ _))))

/-- All numerator parameters are multiplied by `p`. -/
theorem isCyclic_shiftNum {ι κ : Type*} {s : Finset ι} {β : ι → R} (u : Finset κ) {α : κ → R}
    (hx : ∀ i ∈ u, IsUnit (∏ j ∈ s, (α i - β j))) (A : R[X])
    {v : N} (hv : IsCyclicSolution Φ t (A * ∏ i ∈ u, (1 - C (α i) * X))
      (∏ j ∈ s, (1 - C (β j) * X)) v) :
    IsCyclicSolution Φ t (A * ∏ i ∈ u, (1 - C (p * α i) * X))
      (∏ j ∈ s, (1 - C (β j) * X)) (aeval Φ (∏ i ∈ u, (1 - C (α i) * X)) v) := by
  induction u using Finset.cons_induction generalizing A v with
  | empty => simpa using hv
  | cons i u hi ih =>
    rw [prod_cons, mul_left_comm, mul_comm] at hv
    have h1 := shiftNum hΦ ht (hx i (mem_cons_self _ _)) hv
    rw [mul_right_comm] at h1
    have h2 := ih (fun j hj => hx j (mem_cons_of_mem hj)) _ h1
    rw [← Module.End.mul_apply, ← map_mul] at h2
    rwa [prod_cons, ← mul_assoc, prod_cons, mul_comm (1 - _ : R[X]) (∏ i ∈ u, _)]

/-- All denominator parameters are divided by `p`. -/
theorem isCyclic_shiftDen {ι κ : Type*} {s : Finset ι} {α : ι → R} (u : Finset κ) {β : κ → R}
    (hu : IsUnit t) (hx : ∀ i ∈ u, IsUnit (∏ j ∈ s, (p * β i - α j))) (B : R[X])
    {v : N} (hv : IsCyclicSolution Φ t (∏ j ∈ s, (1 - C (α j) * X))
      (B * ∏ i ∈ u, (1 - C (p * β i) * X)) v) :
    IsCyclicSolution Φ t (∏ j ∈ s, (1 - C (α j) * X))
      (B * ∏ i ∈ u, (1 - C (β i) * X)) (aeval Φ (∏ i ∈ u, (1 - C (p * β i) * X)) v) := by
  induction u using Finset.cons_induction generalizing B v with
  | empty => simpa using hv
  | cons i u hi ih =>
    rw [prod_cons, mul_left_comm, mul_comm] at hv
    have h1 := shiftDen hΦ ht hu (hx i (mem_cons_self _ _)) hv
    rw [mul_right_comm] at h1
    have h2 := ih (fun j hj => hx j (mem_cons_of_mem hj)) _ h1
    rw [← Module.End.mul_apply, ← map_mul] at h2
    rwa [prod_cons, ← mul_assoc, prod_cons, mul_comm (1 - _ : R[X]) (∏ i ∈ u, _)]

end Moves

section Companion

variable {n : ℕ}

/-- the companion operator of `Σ_{k ≤ n+1} c_k Φ^k = 0`, where `d_k = c_k / c_{n+1}` -/
def companionOp (τ : K ≃ₐ[R] K) (d : ℕ → K) : (Fin (n + 1) → K) →ₗ[R] (Fin (n + 1) → K) where
  toFun f j := (Fin.cons 0 fun i : Fin n => τ (f i.castSucc) : Fin (n + 1) → K) j
    - d j * τ (f (Fin.last n))
  map_add' f g := by
    funext j; refine Fin.cases ?_ (fun j => ?_) j <;>
      simp only [Fin.cons_zero, Fin.cons_succ, Pi.add_apply, map_add] <;> ring
  map_smul' r f := by
    funext j; refine Fin.cases ?_ (fun j => ?_) j <;>
      simp only [Fin.cons_zero, Fin.cons_succ, Pi.smul_apply, map_smul, RingHom.id_apply,
        smul_sub, mul_smul_comm, smul_zero]

theorem companionOp_smul (τ : K ≃ₐ[R] K) (d : ℕ → K) (k : K) (f : Fin (n + 1) → K) :
    companionOp τ d (k • f) = τ k • companionOp τ d f := by
  funext j; refine Fin.cases ?_ (fun j => ?_) j <;>
    simp only [companionOp, LinearMap.coe_mk, AddHom.coe_mk, Fin.cons_zero, Fin.cons_succ,
      Pi.smul_apply, smul_eq_mul, map_mul] <;> ring

variable (τ : K ≃ₐ[R] K) (d : ℕ → K)

theorem companionOp_single (i : Fin n) :
    companionOp τ d (Pi.single i.castSucc 1) = Pi.single i.succ 1 := by
  funext j; refine Fin.cases ?_ (fun j => ?_) j
  · simp [companionOp, Pi.single_apply, (Fin.castSucc_lt_last i).ne', (Fin.succ_ne_zero i).symm]
  · simp [companionOp, Pi.single_apply, (Fin.castSucc_lt_last i).ne', apply_ite τ]

theorem companionOp_last :
    companionOp τ d (Pi.single (Fin.last n) 1) = fun j : Fin (n + 1) => - d j := by
  funext j; refine Fin.cases ?_ (fun j => ?_) j
  · simp [companionOp]
  · simp [companionOp]

theorem companionOp_pow {i : ℕ} (h : i < n + 1) :
    (companionOp τ d ^ i) (Pi.single 0 1) = Pi.single (⟨i, h⟩ : Fin (n + 1)) 1 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [pow_succ', Module.End.mul_apply, ih (by omega)]
    exact companionOp_single τ d ⟨i, by omega⟩

theorem aeval_eq_sum {N : Type*} [AddCommGroup N] [Module R N] [Module K N] [IsScalarTower R K N]
    (Φ : N →ₗ[R] N) {A : R[X]} {m : ℕ} (hA : A.natDegree < m) (v : N) :
    aeval Φ A v = ∑ k ∈ range m, algebraMap R K (A.coeff k) • (Φ ^ k) v := by
  rw [aeval_eq_sum_range' hA, LinearMap.sum_apply]
  exact sum_congr rfl fun k _ => by rw [LinearMap.smul_apply, algebraMap_smul]

omit [Algebra R K] in
theorem intertwine_pow {M N : Type*} [AddCommGroup M] [Module R M] [Module K M]
    [AddCommGroup N] [Module R N] [Module K N] {Ψ : M →ₗ[R] M} {Φ : N →ₗ[R] N} (G : M →ₗ[K] N)
    (h : ∀ f, G (Ψ f) = Φ (G f)) (i : ℕ) (f : M) : G ((Ψ ^ i) f) = (Φ ^ i) (G f) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, h, ih]

theorem intertwine_aeval {M N : Type*} [AddCommGroup M] [Module R M] [Module K M]
    [IsScalarTower R K M] [AddCommGroup N] [Module R N] [Module K N] [IsScalarTower R K N]
    {Ψ : M →ₗ[R] M} {Φ : N →ₗ[R] N} (G : M →ₗ[K] N) (h : ∀ f, G (Ψ f) = Φ (G f)) (g : R[X])
    (f : M) : G (aeval Ψ g f) = aeval Φ g (G f) := by
  rw [aeval_eq_sum (K := K) Ψ (Nat.lt_succ_self _), aeval_eq_sum (K := K) Φ (Nat.lt_succ_self _),
    map_sum]
  exact sum_congr rfl fun k _ => by rw [map_smul, intertwine_pow G h]

/-- the coefficients `B_k - t A_k` of the equation -/
def eqCoeff (A B : R[X]) (t : K) (k : ℕ) : K :=
  algebraMap R K (B.coeff k) - t * algebraMap R K (A.coeff k)

theorem eq_iff_sum {N : Type*} [AddCommGroup N] [Module R N] [Module K N] [IsScalarTower R K N]
    (Φ : N →ₗ[R] N) {A B : R[X]} (hA : A.natDegree < n + 2) (hB : B.natDegree < n + 2) (t : K)
    (v : N) : aeval Φ B v = t • aeval Φ A v ↔
      ∑ k ∈ range (n + 2), eqCoeff A B t k • (Φ ^ k) v = 0 := by
  rw [aeval_eq_sum Φ (K := K) hA, aeval_eq_sum Φ (K := K) hB, ← sub_eq_zero, smul_sum,
    ← sum_sub_distrib]
  simp only [eqCoeff, sub_smul, mul_smul]

/-- The first basis vector is a cyclic solution of the equation of the companion operator. -/
theorem companionOp_isCyclic {A B : R[X]} (hA : A.natDegree < n + 2) (hB : B.natDegree < n + 2)
    {t u : K} (hu : eqCoeff A B t (n + 1) * u = 1) :
    IsCyclicSolution (companionOp (n := n) τ fun k => u * eqCoeff A B t k) t A B
      (Pi.single 0 1) := by
  constructor
  · rw [eq_iff_sum (n := n) _ hA hB, sum_range_succ, pow_succ', Module.End.mul_apply,
      companionOp_pow τ _ (Nat.lt_succ_self n), show (⟨n, _⟩ : Fin (n + 1)) = Fin.last n from rfl,
      companionOp_last, ← Fin.sum_univ_eq_sum_range (fun k => eqCoeff A B t k •
        (companionOp τ (fun k => u * eqCoeff A B t k) ^ k) (Pi.single (0 : Fin (n + 1)) 1))]
    funext j
    rw [Pi.add_apply, Finset.sum_apply, sum_eq_single j]
    · rw [companionOp_pow τ _ j.2]
      simp only [Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, Pi.zero_apply]
      linear_combination - eqCoeff A B t j * hu
    · intro i _ hi
      rw [companionOp_pow τ _ i.2, Pi.smul_apply, Pi.single_eq_of_ne hi.symm, smul_zero]
    · simp
  · rw [← top_le_iff, ← (Pi.basisFun K (Fin (n + 1))).span_eq, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    rw [Pi.basisFun_apply, ← companionOp_pow τ (fun k => u * eqCoeff A B t k) i.2]
    exact Submodule.subset_span ⟨i, rfl⟩

/-- A solution in a module gives an equivariant map from the companion module. -/
theorem exists_solutionMap {N : Type*} [AddCommGroup N] [Module R N] [Module K N]
    [IsScalarTower R K N] {Φ : N →ₗ[R] N} (hΦ : ∀ (k : K) x, Φ (k • x) = τ k • Φ x) {A B : R[X]}
    (hA : A.natDegree < n + 2) (hB : B.natDegree < n + 2)
    {t u : K} (hu : eqCoeff A B t (n + 1) * u = 1) {v : N} (hv : aeval Φ B v = t • aeval Φ A v) :
    ∃ G : (Fin (n + 1) → K) →ₗ[K] N, G (Pi.single 0 1) = v ∧
      ∀ f, G (companionOp τ (fun k => u * eqCoeff A B t k) f) = Φ (G f) := by
  set c := eqCoeff A B t
  let G : (Fin (n + 1) → K) →ₗ[K] N := Fintype.linearCombination K fun i => (Φ ^ (i : ℕ)) v
  have hG : ∀ f, G f = ∑ i, f i • (Φ ^ (i : ℕ)) v := fun f => Fintype.linearCombination_apply ..
  have hc : (Φ ^ (n + 1)) v = - ∑ j : Fin (n + 1), (u * c j) • (Φ ^ (j : ℕ)) v := by
    have h := (eq_iff_sum (n := n) Φ hA hB t v).1 hv
    rw [sum_range_succ, ← Fin.sum_univ_eq_sum_range (fun k => c k • (Φ ^ k) v)] at h
    have h2 := congrArg (u • ·) h
    simp only [smul_add, smul_smul, smul_sum, smul_zero] at h2
    rw [mul_comm u (eqCoeff A B t (n + 1)), hu, one_smul] at h2
    exact eq_neg_of_add_eq_zero_right h2
  have hc' : ∀ f, G (companionOp τ (fun k => u * c k) f) = Φ (G f) := by
    intro f
    rw [hG, hG, map_sum, Fin.sum_univ_castSucc (f := fun i => Φ (f i • (Φ ^ (i : ℕ)) v))]
    simp only [hΦ, ← Module.End.mul_apply, ← pow_succ', Fin.val_last, Fin.coe_castSucc]
    rw [hc, smul_neg, ← sub_eq_add_neg, smul_sum]
    simp only [companionOp, LinearMap.coe_mk, AddHom.coe_mk, sub_smul, sum_sub_distrib]
    congr 1
    · rw [Fin.sum_univ_succ, Fin.cons_zero, zero_smul, zero_add]
      simp only [Fin.cons_succ, Fin.val_succ]
    · exact sum_congr rfl fun j _ => by rw [smul_smul, mul_comm]
  have h1 : G (Pi.single 0 1) = v := by
    rw [hG, sum_eq_single 0 (fun i _ hi => by rw [Pi.single_eq_of_ne hi, zero_smul]) (by simp)]
    simp
  exact ⟨G, h1, hc'⟩

/-- A cyclic solution in a module gives a map from the companion module. -/
theorem exists_map {N : Type*} [AddCommGroup N] [Module R N] [Module K N] [IsScalarTower R K N]
    {Φ : N →ₗ[R] N} (hΦ : ∀ (k : K) x, Φ (k • x) = τ k • Φ x) {A B : R[X]}
    (hA : A.natDegree < n + 2) (hB : B.natDegree < n + 2)
    {t u : K} (hu : eqCoeff A B t (n + 1) * u = 1) {v : N} (hv : IsCyclicSolution Φ t A B v) :
    ∃ G : (Fin (n + 1) → K) →ₗ[K] N, Function.Surjective G ∧ G (Pi.single 0 1) = v ∧
      ∀ f, G (companionOp τ (fun k => u * eqCoeff A B t k) f) = Φ (G f) := by
  obtain ⟨G, h1, hc'⟩ := exists_solutionMap τ hΦ hA hB hu hv.eq
  refine ⟨G, ?_, h1, hc'⟩
  rw [← LinearMap.range_eq_top, ← top_le_iff, ← hv.span, orbitSpan, Submodule.span_le]
  rintro _ ⟨i, rfl⟩
  induction i with
  | zero => exact ⟨_, h1⟩
  | succ i ih =>
    obtain ⟨f, hf⟩ := ih
    exact ⟨_, (hc' f).trans (by rw [hf, ← Module.End.mul_apply, ← pow_succ'])⟩

/-- A cyclic solution in a companion module gives an isomorphism of companion modules. -/
theorem exists_equiv {d : ℕ → K} {A B : R[X]}
    (hA : A.natDegree < n + 2) (hB : B.natDegree < n + 2)
    {t u : K} (hu : eqCoeff A B t (n + 1) * u = 1)
    {v : Fin (n + 1) → K} (hv : IsCyclicSolution (companionOp (n := n) τ d) t A B v) :
    ∃ G : (Fin (n + 1) → K) ≃ₗ[K] (Fin (n + 1) → K), G (Pi.single 0 1) = v ∧
      ∀ f, G (companionOp τ (fun k => u * eqCoeff A B t k) f) = companionOp τ d (G f) := by
  obtain ⟨G, h1, h3, h2⟩ := exists_map τ (companionOp_smul τ d) hA hB hu hv
  exact ⟨LinearEquiv.ofBijective G
    (OrzechProperty.bijective_of_surjective_endomorphism G h1), h3, h2⟩

end Companion

section Rows

variable {n : ℕ}

/-- `L f` is the combination of the rows `L e_i`. -/
theorem apply_eq_sum {m : ℕ} (L : (Fin m → K) →ₗ[K] (Fin m → K)) (f : Fin m → K) (j : Fin m) :
    L f j = ∑ i, f i * L (Pi.single i 1) j := by
  conv_lhs => rw [← (Pi.basisFun K (Fin m)).sum_repr f]
  simp [Finset.sum_apply]

/-- the rows of the companion matrix of `Σ_{k ≤ n+1} c_k y_k = 0`: the row `i < n` is `e_{i+1}`,
and the last row is `-c_j / c_{n+1}` -/
noncomputable def companionRow (c : ℕ → K) (i j : Fin (n + 1)) : K :=
  if (i : ℕ) < n then if (j : ℕ) = i + 1 then 1 else 0 else -(Ring.inverse (c (n + 1)) * c j)

theorem companionOp_apply_single (τ : K ≃ₐ[R] K) (c : ℕ → K) (i j : Fin (n + 1)) :
    companionOp τ (fun k => Ring.inverse (c (n + 1)) * c k) (Pi.single i 1) j
      = companionRow c i j := by
  refine Fin.lastCases ?_ (fun i => ?_) i
  · rw [companionOp_last]; simp [companionRow]
  · rw [companionOp_single]; simp [companionRow, Pi.single_apply, Fin.ext_iff]

theorem map_inverse_equiv (σ : K ≃ₐ[R] K) (x : K) : Ring.inverse (σ x) = σ (Ring.inverse x) := by
  by_cases h : IsUnit x
  · obtain ⟨u, rfl⟩ := h
    rw [Ring.inverse_unit]
    exact Ring.inverse_unit (Units.map (σ : K →* K) u)
  · rw [Ring.inverse_non_unit _ h, map_zero, Ring.inverse_non_unit]
    rwa [MulEquiv.isUnit_map σ]

/-- An intertwining map of companion modules, in rows. -/
theorem rows_of_intertwine (σ : K ≃ₐ[R] K) {c d : ℕ → K}
    (F : (Fin (n + 1) → K) →ₗ[K] (Fin (n + 1) → K))
    (hF : ∀ f, F (companionOp σ.symm (fun k => Ring.inverse (c (n + 1)) * c k) f)
      = companionOp σ.symm (fun k => Ring.inverse (d (n + 1)) * d k) (F f)) (i j : Fin (n + 1)) :
    ∑ k, companionRow (fun l => σ (c l)) i k * σ (F (Pi.single k 1) j)
      = ∑ k, F (Pi.single i 1) k * companionRow (fun l => σ (d l)) k j := by
  have hr : ∀ (c : ℕ → K) (i j : Fin (n + 1)),
      companionRow (fun l => σ (c l)) i j = σ (companionRow c i j) := by
    intro c i j
    have : Ring.inverse (σ (c (n + 1))) = σ (Ring.inverse (c (n + 1))) :=
      map_inverse_equiv σ _
    unfold companionRow
    split_ifs <;> simp [this]
  have h := congrArg σ (congrFun (hF (Pi.single i 1)) j)
  have h3 : ∀ f : Fin (n + 1) → K,
      companionOp σ.symm (fun k => Ring.inverse (d (n + 1)) * d k) f j
        = ∑ k, σ.symm (f k) * companionRow d k j := by
    intro f
    conv_lhs => rw [← (Pi.basisFun K (Fin (n + 1))).sum_repr f]
    simp only [map_sum, companionOp_smul, Pi.basisFun_repr, Pi.basisFun_apply, Finset.sum_apply,
      Pi.smul_apply, smul_eq_mul, companionOp_apply_single]
  rw [apply_eq_sum, h3, map_sum, map_sum] at h
  simp only [map_mul, AlgEquiv.apply_symm_apply, companionOp_apply_single] at h
  simp only [hr]
  exact h

end Rows

section Pairing

variable {n : ℕ} (q : Rˣ) (t : K) (A B : ℕ → R)

/-- the matrix `P`: `P_00 = 1 - t`, and `P_ij = -(B_{i+j} - q^{-j} t A_{i+j})` for `i, j ≥ 1` -/
def pairing (i j : ℕ) : K :=
  if i = 0 then if j = 0 then 1 - t else 0 else if j = 0 then 0 else
    -(algebraMap R K (B (i + j)) - t * algebraMap R K (↑(q⁻¹ ^ j) * A (i + j)))

variable (hA0 : A 0 = 1) (hB0 : B 0 = 1) (hA : ∀ k, n + 1 < k → A k = 0)
  (hB : ∀ k, n + 1 < k → B k = 0)
include hA0 hB0 hA hB

omit hA hB in
theorem pairing_step (i j : ℕ) :
    (if i = 0 then 0 else pairing q (q • t) A B (i - 1) j)
        + (if j = 1 then algebraMap R K (B i) - t * algebraMap R K (A i) else 0)
      = (if j = 0 then 0 else pairing q t A B i (j - 1))
        + if i = 1 then algebraMap R K (B j) - q • t * algebraMap R K (↑(q⁻¹ ^ j) * A j)
          else 0 := by
  have hq : algebraMap R K q * algebraMap R K ↑q⁻¹ = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  have idx : ∀ i j : ℕ, i + 1 + 1 + j + 1 = i + j + 1 + 1 + 1 := fun i j => by omega
  have idx1 : ∀ i j : ℕ, i + 1 + j + 1 + 1 = i + j + 1 + 1 + 1 := fun i j => by omega
  have idx2 : ∀ j : ℕ, 1 + j + 1 = j + 1 + 1 := fun j => by omega
  rcases i with _ | _ | i <;> rcases j with _ | _ | j <;>
    simp [pairing, hA0, hB0, Units.smul_def, Algebra.smul_def, pow_succ, ← add_assoc]
  all_goals
    try simp only [idx, idx1, idx2]
    first
      | ring1
      | linear_combination (t * algebraMap R K (A 1)) * hq
      | linear_combination (-t * algebraMap R K (A 1)) * hq
      | linear_combination (t * algebraMap R K (A (i + 1 + 1))) * hq
      | linear_combination (-t * algebraMap R K ↑q⁻¹ * algebraMap R K ↑q⁻¹ ^ j
          * algebraMap R K (A (j + 1 + 1))) * hq
      | linear_combination (t * algebraMap R K ↑q⁻¹ * algebraMap R K ↑q⁻¹ ^ j
          * algebraMap R K (A (j + 1 + 1))) * hq
      | linear_combination (t * algebraMap R K ↑q⁻¹ * algebraMap R K ↑q⁻¹ ^ j
          * algebraMap R K (A (i + j + 1 + 1 + 1))) * hq

/-- The equation `A(t)ᵀ P(q t) = P(t) Ã(q t)`. -/
theorem companion_pairing
    (h1 : IsUnit (algebraMap R K (B (n + 1)) - t * algebraMap R K (A (n + 1))))
    (h2 : IsUnit (algebraMap R K (B (n + 1))
      - q • t * algebraMap R K (↑(q⁻¹ ^ (n + 1)) * A (n + 1))))
    (i j : Fin (n + 1)) :
    ∑ k, companionRow (fun l => algebraMap R K (B l) - t * algebraMap R K (A l)) k i
        * pairing q (q • t) A B k j
      = ∑ k : Fin (n + 1), pairing q t A B i k * companionRow (fun l => algebraMap R K (B l)
        - q • t * algebraMap R K (↑(q⁻¹ ^ l) * A l)) k j := by
  have hq : algebraMap R K q * algebraMap R K ↑q⁻¹ = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  have e1 := Ring.inverse_mul_cancel _ h1
  have e2 := Ring.inverse_mul_cancel _ h2
  have key := pairing_step q t A B hA0 hB0 i j
  rcases n with _ | m
  · obtain rfl : i = 0 := Fin.fin_one_eq_zero i
    obtain rfl : j = 0 := Fin.fin_one_eq_zero j
    have h : algebraMap R K (B (0 + 1)) - q • t * algebraMap R K (↑(q⁻¹ ^ (0 + 1)) * A (0 + 1))
        = algebraMap R K (B (0 + 1)) - t * algebraMap R K (A (0 + 1)) := by
      simp only [Units.smul_def, Algebra.smul_def, map_mul, zero_add, pow_one]
      linear_combination (-t * algebraMap R K (A 1)) * hq
    simp only [companionRow, pairing, Fin.sum_univ_castSucc, Fin.sum_univ_zero, Fin.val_last, h,
      Fin.val_zero, lt_irrefl, if_false, if_true, hA0, hB0, pow_zero, Units.val_one, mul_one,
      map_one]
    ring
  · rw [Fin.sum_univ_castSucc, Fin.sum_univ_castSucc (n := m + 1)
      (f := fun k => pairing q t A B i k * _)]
    have s1 : ∑ k : Fin (m + 1), companionRow (fun l => algebraMap R K (B l)
          - t * algebraMap R K (A l)) k.castSucc i * pairing q (q • t) A B k.castSucc j
        = if (i : ℕ) = 0 then 0 else pairing q (q • t) A B (i - 1) j := by
      refine Fin.cases ?_ (fun i => ?_) i
      · exact sum_eq_zero fun k _ => by simp [companionRow, (Nat.le_of_lt_succ k.2).not_gt]
      · rw [sum_eq_single i (fun k _ hk => ?_) (by simp)]
        · simp [companionRow, (Nat.le_of_lt_succ i.2).not_gt]
        · have : (i : ℕ) ≠ k := fun h => hk (Fin.ext h.symm)
          simp [companionRow, this, (Nat.le_of_lt_succ k.2).not_gt]
    have s2 : ∑ k : Fin (m + 1), pairing q t A B i k.castSucc * companionRow
          (fun l => algebraMap R K (B l) - q • t * algebraMap R K (↑(q⁻¹ ^ l) * A l)) k.castSucc j
        = if (j : ℕ) = 0 then 0 else pairing q t A B i (j - 1) := by
      refine Fin.cases ?_ (fun j => ?_) j
      · exact sum_eq_zero fun k _ => by simp [companionRow, (Nat.le_of_lt_succ k.2).not_gt]
      · rw [sum_eq_single j (fun k _ hk => ?_) (by simp)]
        · simp [companionRow, (Nat.le_of_lt_succ j.2).not_gt]
        · have : (j : ℕ) ≠ k := fun h => hk (Fin.ext h.symm)
          simp [companionRow, this, (Nat.le_of_lt_succ k.2).not_gt]
    have p1 : pairing q (q • t) A B (m + 1) j = if (j : ℕ) = 1 then
        -(algebraMap R K (B (m + 1 + 1)) - t * algebraMap R K (A (m + 1 + 1))) else 0 := by
      rcases hj : (j : ℕ) with _ | _ | l
      · simp [pairing]
      · simp [pairing, Units.smul_def, Algebra.smul_def]
        linear_combination (t * algebraMap R K (A (m + 1 + 1))) * hq
      · simp [pairing, hA (m + 1 + (l + 1 + 1)) (by omega), hB (m + 1 + (l + 1 + 1)) (by omega)]
    have p2 : pairing q t A B i (m + 1) = if (i : ℕ) = 1 then
        -(algebraMap R K (B (m + 1 + 1)) - q • t * algebraMap R K
          (↑(q⁻¹ ^ (m + 1 + 1)) * A (m + 1 + 1))) else 0 := by
      rcases hi : (i : ℕ) with _ | _ | l
      · simp [pairing]
      · simp [pairing, Units.smul_def, Algebra.smul_def, show 0 + 1 + (m + 1) = m + 1 + 1 by omega]
        rw [pow_succ _ (m + 1)]
        linear_combination
          (-t * algebraMap R K ↑q⁻¹ ^ (m + 1) * algebraMap R K (A (m + 1 + 1))) * hq
      · simp [pairing, hA (l + 1 + 1 + (m + 1)) (by omega), hB (l + 1 + 1 + (m + 1)) (by omega)]
    rw [s1, s2, Fin.val_last, p1, p2]
    simp only [companionRow, Fin.val_last, lt_irrefl, if_false]
    generalize Ring.inverse (algebraMap R K (B (m + 1 + 1)) - t * _) = u at e1 ⊢
    generalize Ring.inverse (algebraMap R K (B (m + 1 + 1)) - q • t * _) = w at e2 ⊢
    generalize q • t = s at *
    split_ifs at key ⊢ <;> first
      | linear_combination key
      | linear_combination key + (algebraMap R K (B i) - t * algebraMap R K (A i)) * e1
      | linear_combination key - (algebraMap R K (B j)
          - s * algebraMap R K (↑(q⁻¹ ^ (j : ℕ)) * A j)) * e2
      | linear_combination key + (algebraMap R K (B i) - t * algebraMap R K (A i)) * e1
          - (algebraMap R K (B j) - s * algebraMap R K (↑(q⁻¹ ^ (j : ℕ)) * A j)) * e2

omit hA0 hB0 in
/-- The rows of `P` span. -/
theorem pairing_surjective (ht : IsUnit (1 - t))
    (h : ∀ j ≤ n, IsUnit (algebraMap R K (B (n + 1))
      - t * algebraMap R K (↑(q⁻¹ ^ j) * A (n + 1)))) :
    Function.Surjective (Fintype.linearCombination K
      fun i j : Fin (n + 1) => pairing q t A B i j) := by
  set L := Fintype.linearCombination K fun i j : Fin (n + 1) => pairing q t A B i j
  have hL : ∀ i : Fin (n + 1),
      (fun j : Fin (n + 1) => pairing q t A B i j) ∈ LinearMap.range L := fun i =>
    ⟨Pi.single i 1, by simp [L, Fintype.linearCombination_apply_single]⟩
  have key : ∀ m : ℕ, ∀ hm : m < n + 1, 
      (Pi.single (⟨m, hm⟩ : Fin (n + 1)) 1 : Fin (n + 1) → K) ∈ LinearMap.range L := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro hm
      have hu : IsUnit (pairing q t A B (if m = 0 then 0 else n + 1 - m) m) := by
        rcases Nat.eq_zero_or_pos m with rfl | h0
        · simpa [pairing] using ht
        · rw [if_neg h0.ne', pairing, if_neg (by omega), if_neg h0.ne',
            show n + 1 - m + m = n + 1 by omega]
          exact (h m (by omega)).neg
      have h0 : ∀ j : ℕ, m < j → pairing q t A B (if m = 0 then 0 else n + 1 - m) j = 0 := by
        intro j hj
        rcases Nat.eq_zero_or_pos m with rfl | h0
        · simp [pairing, hj.ne']
        · rw [if_neg h0.ne', pairing, if_neg (by omega), if_neg (by omega), hA _ (by omega),
            hB _ (by omega)]
          simp
      have hi : (if m = 0 then 0 else n + 1 - m) < n + 1 := by split_ifs <;> omega
      generalize (if m = 0 then 0 else n + 1 - m) = i at hu h0 hi
      obtain ⟨u, hu⟩ := hu
      have h1 := hL ⟨i, hi⟩
      have h2 : (Pi.single (⟨m, hm⟩ : Fin (n + 1)) 1 : Fin (n + 1) → K) = (↑u⁻¹ : K) •
          ((fun j : Fin (n + 1) => pairing q t A B i j)
            - ∑ j ∈ (univ : Finset (Fin (n + 1))).filter (fun j : Fin (n + 1) => (j : ℕ) < m),
              pairing q t A B i j • (Pi.single j 1 : Fin (n + 1) → K)) := by
        funext j
        have hs : (∑ j ∈ (univ : Finset (Fin (n + 1))).filter (fun j : Fin (n + 1) => (j : ℕ) < m),
              pairing q t A B i j • (Pi.single j 1 : Fin (n + 1) → K)) j
            = if (j : ℕ) < m then pairing q t A B i j else 0 := by
          simp [Finset.sum_apply, Pi.single_apply]
        rw [Pi.smul_apply, Pi.sub_apply, hs, smul_eq_mul, Pi.single_apply]
        simp only [Fin.ext_iff]
        rcases lt_trichotomy (j : ℕ) m with hj | hj | hj
        · simp [hj, hj.ne]
        · simp [hj, ← hu]
        · simp [hj.ne', hj.not_gt, h0 _ hj]
      rw [h2]
      exact Submodule.smul_mem _ _ (Submodule.sub_mem _ h1 (Submodule.sum_mem _ fun j hj =>
        Submodule.smul_mem _ _ (ih j (mem_filter.1 hj).2 j.2)))
  rw [← LinearMap.range_eq_top, ← top_le_iff, ← (Pi.basisFun K (Fin (n + 1))).span_eq,
    Submodule.span_le]
  rintro _ ⟨i, rfl⟩
  rw [Pi.basisFun_apply]
  exact key i i.2

end Pairing

section Main

variable {n : ℕ}

/-- `∏ (1 - a_i X)` -/
noncomputable def numPoly (a : Fin (n + 1) → R) : R[X] := ∏ i, (1 - C (a i) * X)

/-- `(1 - X) ∏ (1 - q⁻¹ b_j X)` -/
noncomputable def denPoly (q : Rˣ) (b : Fin n → R) : R[X] :=
  (1 - X) * ∏ j, (1 - C (↑q⁻¹ * b j) * X)

/-- the coefficients of `(1 - Φ) ∏ (1 - q⁻¹ b_j Φ) - t ∏ (1 - a_i Φ)` -/
noncomputable def hypCoeff (t : K) (a : Fin (n + 1) → R) (b : Fin n → R) (q : Rˣ) : ℕ → K :=
  eqCoeff (numPoly a) (denPoly q b) t

theorem linear_natDegree (x : R) : (C x * X).natDegree ≤ 1 :=
  (natDegree_C_mul_le _ _).trans natDegree_X_le

theorem prod_natDegree {ι : Type*} (s : Finset ι) (a : ι → R) :
    (∏ i ∈ s, (1 - C (a i) * X)).natDegree ≤ s.card := by
  refine (natDegree_prod_le _ _).trans ((sum_le_card_nsmul _ _ 1 fun i _ => ?_).trans (by simp))
  refine (natDegree_sub_le _ _).trans ?_
  simpa using linear_natDegree (a i)

theorem prod_coeff_zero {ι : Type*} (s : Finset ι) (a : ι → R) :
    (∏ i ∈ s, (1 - C (a i) * X)).coeff 0 = 1 := by
  simp [coeff_zero_eq_eval_zero, eval_prod]

theorem prod_coeff_card {ι : Type*} (s : Finset ι) (a : ι → R) :
    (∏ i ∈ s, (1 - C (a i) * X)).coeff s.card = ∏ i ∈ s, -a i := by
  have := coeff_prod_of_natDegree_le s (fun i => 1 - C (a i) * X) 1 fun i _ => by
    refine (natDegree_sub_le _ _).trans ?_
    simpa using linear_natDegree (a i)
  rw [mul_one] at this
  rw [this]
  exact prod_congr rfl fun i _ => by simp [coeff_one]

theorem denPoly_eq (q : Rˣ) (b : Fin n → R) :
    denPoly q b = ∏ j, (1 - C ((Fin.cons 1 fun j => ↑q⁻¹ * b j : Fin (n + 1) → R) j) * X) := by
  rw [Fin.prod_univ_succ]; simp [denPoly]

theorem numPoly_smul (a : Fin (n + 1) → R) (x : R) (k : ℕ) :
    (numPoly fun i => x * a i).coeff k = x ^ k * (numPoly a).coeff k := by
  have : (numPoly fun i => x * a i) = (numPoly a).comp (C x * X) := by
    rw [numPoly, numPoly, Polynomial.prod_comp]
    exact prod_congr rfl fun i _ => by simp; ring
  rw [this, comp_C_mul_X_coeff, mul_comm]

/-- An invertible linear map gives inverse matrices, in rows. -/
theorem rows_mul_symm {m : ℕ} (L : (Fin m → K) ≃ₗ[K] (Fin m → K)) (i j : Fin m) :
    ∑ k, L (Pi.single i 1) k * L.symm (Pi.single k 1) j = if i = j then 1 else 0 := by
  have := apply_eq_sum L.symm.toLinearMap (L (Pi.single i 1)) j
  simp only [LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] at this
  rw [← this, Pi.single_apply]
  simp only [eq_comm]

theorem natDegree_num (a : Fin (n + 1) → R) : (numPoly a).natDegree < n + 2 :=
  Nat.lt_succ_of_le ((prod_natDegree _ _).trans (by simp))

theorem natDegree_den (q : Rˣ) (b : Fin n → R) : (denPoly q b).natDegree < n + 2 := by
  rw [denPoly_eq]; exact natDegree_num _

theorem coeff_num (a : Fin (n + 1) → R) :
    (numPoly a).coeff (n + 1) = (-1) ^ (n + 1) * ∏ i, a i := by
  have := prod_coeff_card univ a
  rw [card_univ, Fintype.card_fin, prod_neg] at this
  simpa [numPoly] using this

theorem coeff_den (q : Rˣ) (b : Fin n → R) :
    (denPoly q b).coeff (n + 1) = (-1) ^ (n + 1) * (↑(q⁻¹ ^ n) * ∏ j, b j) := by
  rw [denPoly_eq]
  refine (coeff_num _).trans ?_
  rw [Fin.prod_univ_succ]
  simp [prod_mul_distrib]

/-- The leading coefficients that occur are units. -/
theorem isUnit_lead {t : K} {q : Rˣ} {x y : R}
    (hl : ∀ k : ℤ, IsUnit (algebraMap R K y - t * algebraMap R K (↑(q ^ k) * x))) (m k : ℤ) :
    IsUnit (algebraMap R K ((-1) ^ (n + 1) * (↑(q ^ m) * y))
      - t * algebraMap R K (↑(q ^ k) * ((-1) ^ (n + 1) * x))) := by
  have h := ((((isUnit_one (M := R)).neg.pow (n + 1)).mul (q ^ m).isUnit).map
    (algebraMap R K)).mul (hl (k - m))
  convert h using 1
  have : (↑(q ^ k) : R) = ↑(q ^ m) * ↑(q ^ (k - m)) := by
    rw [← Units.val_mul, ← zpow_add]; congr 2; ring
  rw [this]
  simp only [map_mul]
  ring

/-- **Garoufalidis and Wheeler, Proposition 3.1**, over a commutative ring. -/
theorem exists_selfDuality.{v} (σ : K ≃ₐ[R] K) (q : Rˣ) (t : K) (hσ : σ t = q • t)
    (a : Fin (n + 1) → R) (b : Fin n → R) (ht : IsUnit t) (ht1 : IsUnit (1 - t))
    (ha : ∀ i, IsUnit (a i - 1)) (hab : ∀ i j, IsUnit (a i - b j))
    (hab' : ∀ i j, IsUnit (a i - ↑q⁻¹ * b j))
    (hl : ∀ k : ℤ, IsUnit (algebraMap R K (∏ j, b j)
      - t * algebraMap R K (↑(q ^ k) * ∏ i, a i))) :
    ∃ Q Q' : Fin (n + 1) → Fin (n + 1) → K,
      (∀ i j, ∑ k, Q i k * Q' k j = if i = j then 1 else 0) ∧
      (∀ i j, ∑ k, Q' i k * Q k j = if i = j then 1 else 0) ∧
      (∀ i j, ∑ k, companionRow (hypCoeff t a b q) k i * σ (Q k j)
        = ∑ k, Q i k * companionRow (hypCoeff (q • t) a b q⁻¹) k j) ∧
      ∀ (N : Type v) [AddCommGroup N] [Module R N] [Module K N] [IsScalarTower R K N]
        (φ : N →ₗ[R] N) (_ : ∀ (k : K) x, φ (k • x) = σ.symm k • φ x) (y : N),
        aeval φ (denPoly q b) y = t • aeval φ (numPoly a) y → ∀ i : Fin (n + 1),
        ∑ j : Fin (n + 1), Q i j • (φ ^ (j : ℕ)) (aeval φ (∏ i, (1 - C (b i) * X))
          (aeval φ (∏ i, (1 - C (↑q⁻¹ * b i) * X)) y))
        = ∑ j : Fin (n + 1), pairing q t (numPoly a).coeff (denPoly q b).coeff i j
          • (φ ^ (j : ℕ)) (aeval φ (numPoly a) y) := by
  have hτ : σ.symm t = (↑q⁻¹ : R) • t := by
    rw [AlgEquiv.symm_apply_eq, map_smul, hσ, Units.smul_def, smul_smul, Units.inv_mul, one_smul]
  have pq : ∀ x : R, (↑q⁻¹ : R) * (q * x) = x := fun x => by
    rw [← mul_assoc, Units.inv_mul, one_mul]
  -- the three equations
  have uS : IsUnit (hypCoeff t a b q (n + 1)) := by
    have := isUnit_lead (n := n) hl (-n) 0
    rw [hypCoeff, eqCoeff, coeff_num, coeff_den]
    simpa using this
  have uT : IsUnit (hypCoeff t a b q⁻¹ (n + 1)) := by
    have := isUnit_lead (n := n) hl n 0
    rw [hypCoeff, eqCoeff, coeff_num, coeff_den]
    simpa using this
  have uP : ∀ k : ℕ, IsUnit (algebraMap R K ((denPoly q b).coeff (n + 1))
      - t * algebraMap R K (↑(q⁻¹ ^ k) * (numPoly a).coeff (n + 1))) := fun k => by
    have := isUnit_lead (n := n) hl (-n) (-k)
    rw [coeff_num, coeff_den]
    simpa using this
  set a' : Fin (n + 1) → R := fun i => ↑q⁻¹ * a i with ha'
  have ea : ∀ k, (numPoly a').coeff k = ↑(q⁻¹ ^ k) * (numPoly a).coeff k := fun k => by
    rw [ha', numPoly_smul, Units.val_pow_eq_pow_val]
  have uP' : IsUnit (hypCoeff t a' b q (n + 1)) := by
    rw [hypCoeff, eqCoeff, ea]; exact uP _
  have inv : ∀ {x : K}, IsUnit x → x * Ring.inverse x = 1 := fun h => Ring.mul_inverse_cancel _ h
  have h0 := companionOp_isCyclic (n := n) σ.symm (natDegree_num a) (natDegree_den q b) (inv uS)
  have hc := companionOp_smul (n := n) σ.symm
    (fun k => Ring.inverse (hypCoeff t a b q (n + 1)) * hypCoeff t a b q k)
  let ΦS : (Fin (n + 1) → K) →ₗ[R] (Fin (n + 1) → K) := companionOp (n := n) σ.symm
    (fun k => Ring.inverse (hypCoeff t a b q (n + 1)) * hypCoeff t a b q k)
  -- shift of `a`
  have h1 : IsCyclicSolution ΦS t
      (numPoly a') (denPoly q b) (aeval ΦS (numPoly a) (Pi.single 0 1)) := by
    have := isCyclic_shiftNum hc hτ (s := univ) (β := Fin.cons 1 fun j => ↑q⁻¹ * b j) univ (α := a)
      (v := Pi.single 0 1) (fun i _ => by
        rw [Fin.prod_univ_succ]
        exact (ha i).mul (IsUnit.prod_univ_iff.2 fun j => hab' i j)) 1
      (by rw [one_mul, ← denPoly_eq]; exact h0)
    rwa [one_mul, ← denPoly_eq] at this
  -- shift of `b`, twice
  have h2 : IsCyclicSolution ΦS t
      (numPoly a) (denPoly q⁻¹ b) (aeval ΦS (∏ i, (1 - C (b i) * X))
        (aeval ΦS (∏ i, (1 - C (↑q⁻¹ * b i) * X)) (Pi.single 0 1))) := by
    have s1 := isCyclic_shiftDen hc hτ (s := univ) (α := a) univ (β := b) ht
      (fun i _ => IsUnit.prod_univ_iff.2 fun j => by simpa using (hab' j i).neg) (1 - X) h0
    have s2 := isCyclic_shiftDen hc hτ (s := univ) (α := a) univ (β := fun i => q * b i) ht
      (fun i _ => IsUnit.prod_univ_iff.2 fun j => by
        rw [pq]; simpa using (hab j i).neg) (1 - X) (by simpa only [pq] using s1)
    simp only [pq] at s2
    simp only [denPoly, inv_inv]
    exact s2
  obtain ⟨E1, hE10, hE1⟩ := exists_equiv σ.symm (natDegree_num a') (natDegree_den q b) (inv uP') h1
  obtain ⟨E2, hE20, hE2⟩ := exists_equiv σ.symm (natDegree_num a) (natDegree_den q⁻¹ b) (inv uT) h2
  let F := E1.trans E2.symm
  have hF := rows_of_intertwine σ (c := hypCoeff t a' b q) (d := hypCoeff t a b q⁻¹) F.toLinearMap
    (fun f => by
      change E2.symm (E1 _) = companionOp _ _ (E2.symm (E1 f))
      rw [LinearEquiv.symm_apply_eq]
      exact (hE1 f).trans ((congrArg _ (E2.apply_symm_apply _).symm).trans (hE2 _).symm))
  -- the pairing
  have hA0 : (numPoly a).coeff 0 = 1 := prod_coeff_zero _ _
  have hB0 : (denPoly q b).coeff 0 = 1 := by rw [denPoly_eq]; exact prod_coeff_zero _ _
  have hA : ∀ k, n + 1 < k → (numPoly a).coeff k = 0 := fun k hk =>
    coeff_eq_zero_of_natDegree_lt ((natDegree_num a).trans_le hk)
  have hB : ∀ k, n + 1 < k → (denPoly q b).coeff k = 0 := fun k hk =>
    coeff_eq_zero_of_natDegree_lt ((natDegree_den q b).trans_le hk)
  let P : (Fin (n + 1) → K) ≃ₗ[K] (Fin (n + 1) → K) := LinearEquiv.ofBijective _
    (OrzechProperty.bijective_of_surjective_endomorphism _
      (pairing_surjective q t _ _ hA hB ht1 fun j _ => uP j))
  have hP : ∀ i j, P (Pi.single i 1) j
      = pairing q t (numPoly a).coeff (denPoly q b).coeff i j := fun i j => by
    change Fintype.linearCombination K (fun i j : Fin (n + 1) =>
      pairing q t (numPoly a).coeff (denPoly q b).coeff i j) (Pi.single i 1) j = _
    rw [Fintype.linearCombination_apply_single, one_smul]
  have hσq : ∀ x : R, σ (algebraMap R K x) = algebraMap R K x := σ.commutes
  have hσc : ∀ (a : Fin (n + 1) → R) (r : Rˣ) l,
      σ (hypCoeff t a b r l) = hypCoeff (q • t) a b r l := fun a r l => by
    simp only [hypCoeff, eqCoeff, map_sub, map_mul, hσq, hσ]
  have hσP : ∀ i j, σ (P (Pi.single i 1) j)
      = pairing q (q • t) (numPoly a).coeff (denPoly q b).coeff i j := fun i j => by
    rw [hP]; unfold pairing
    split_ifs <;> simp only [map_sub, map_mul, map_neg, map_one, map_zero, hσq, hσ]
  have hPP := companion_pairing (n := n) q t _ _ hA0 hB0 hA hB (by simpa using uP 0) (by
    have h3 : q • t * algebraMap R K (↑(q⁻¹ ^ (n + 1)) * (numPoly a).coeff (n + 1))
        = t * algebraMap R K (↑(q⁻¹ ^ n) * (numPoly a).coeff (n + 1)) := by
      have hq : algebraMap R K q * algebraMap R K ↑q⁻¹ = 1 := by
        rw [← map_mul, Units.mul_inv, map_one]
      simp only [Units.smul_def, Algebra.smul_def, map_mul, pow_succ, Units.val_mul]
      linear_combination (t * algebraMap R K ↑(q⁻¹ ^ n)
        * algebraMap R K ((numPoly a).coeff (n + 1))) * hq
    rw [h3]; exact uP n)
  have hQ : ∀ i j, (P.trans F) (Pi.single i 1) j
      = ∑ k, P (Pi.single i 1) k * F (Pi.single k 1) j := fun i j =>
    apply_eq_sum F.toLinearMap (P (Pi.single i 1)) j
  simp only [hσc] at hF
  refine ⟨fun i j => (P.trans F) (Pi.single i 1) j, fun i j => (P.trans F).symm (Pi.single i 1) j,
    rows_mul_symm _, rows_mul_symm (P.trans F).symm, fun i j => ?_, ?_⟩
  · have hr : ∀ l j, companionRow (hypCoeff (q • t) a' b q) l j = companionRow (n := n)
        (fun l => algebraMap R K ((denPoly q b).coeff l)
          - q • t * algebraMap R K (↑(q⁻¹ ^ l) * (numPoly a).coeff l)) l j := fun l j => by
      simp only [companionRow, hypCoeff, eqCoeff, ea]
    calc ∑ k, companionRow (hypCoeff t a b q) k i * σ ((P.trans F) (Pi.single k 1) j)
        = ∑ l, (∑ k, companionRow (hypCoeff t a b q) k i * σ (P (Pi.single k 1) l))
            * σ (F (Pi.single l 1) j) := by
          simp only [hQ, map_sum, map_mul, mul_sum, sum_mul, mul_assoc]
          rw [sum_comm]
      _ = ∑ l, (∑ k, P (Pi.single i 1) k * companionRow (hypCoeff (q • t) a' b q) k l)
            * σ (F (Pi.single l 1) j) := by
          refine sum_congr rfl fun l _ => ?_
          congr 1
          simp only [hσP]
          simp only [hP, hr]
          exact hPP i l
      _ = ∑ k, P (Pi.single i 1) k
            * ∑ l, companionRow (hypCoeff (q • t) a' b q) k l * σ (F (Pi.single l 1) j) := by
          simp only [mul_sum, sum_mul, mul_assoc]
          rw [sum_comm]
      _ = ∑ k, P (Pi.single i 1) k
            * ∑ l, F (Pi.single k 1) l * companionRow (hypCoeff (q • t) a b q⁻¹) l j :=
          sum_congr rfl fun k _ => congrArg _ (hF k j)
      _ = _ := by
          simp only [hQ, mul_sum, sum_mul, mul_assoc]
          rw [sum_comm]
  · intro N _ _ _ _ φ hφ y hy i
    obtain ⟨Λ, hΛ0, hΛ⟩ := exists_solutionMap σ.symm hφ (natDegree_num a) (natDegree_den q b)
      (inv uS) hy
    have hpow : ∀ (E : (Fin (n + 1) → K) ≃ₗ[K] (Fin (n + 1) → K)) (d : ℕ → K),
        (∀ f, E (companionOp σ.symm d f) = companionOp σ.symm
          (fun k => Ring.inverse (hypCoeff t a b q (n + 1)) * hypCoeff t a b q k) (E f)) →
        ∀ j : Fin (n + 1), Λ (E (Pi.single j 1)) = (φ ^ (j : ℕ)) (Λ (E (Pi.single 0 1))) := by
      intro E d hE j
      rw [← companionOp_pow σ.symm d j.2]
      exact intertwine_pow (Λ ∘ₗ E.toLinearMap) (fun f => by
        change Λ (E _) = φ (Λ (E f))
        rw [hE]; exact hΛ _) j _
    have hae : ∀ g f, Λ (aeval ΦS g f) = aeval φ g (Λ f) := fun g f =>
      intertwine_aeval Λ hΛ g f
    have e1 := hpow E1 _ hE1
    have e2 := hpow E2 _ hE2
    rw [hE10, hae, hΛ0] at e1
    rw [hE20, hae, hae, hΛ0] at e2
    have hlin : ∀ (G : (Fin (n + 1) → K) →ₗ[K] N) (f : Fin (n + 1) → K),
        G f = ∑ j, f j • G (Pi.single j 1) := by
      intro G f
      conv_lhs => rw [← (Pi.basisFun K (Fin (n + 1))).sum_repr f]
      simp
    simp only [← e1, ← e2, ← hP]
    refine (hlin (Λ ∘ₗ E2.toLinearMap) _).symm.trans (Eq.trans ?_ (hlin (Λ ∘ₗ E1.toLinearMap) _))
    change Λ (E2 (E2.symm (E1 _))) = Λ (E1 _)
    rw [LinearEquiv.apply_symm_apply]
    rfl

end Main

end MathlibExt.QDifference
