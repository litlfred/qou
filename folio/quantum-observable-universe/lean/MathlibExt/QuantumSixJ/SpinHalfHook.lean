/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.QInt
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module

/-!
# Three spin-`1/2` strands: the hook associator, division-free

The smallest non-trivial quantum `6j` symbol.  Three strands of colour `1` (spin `1/2`) with total
colour `1` have a two-dimensional recoupling space, the hook `(2, 1)`.  Coupling strands `1, 2`
first, or strands `2, 3` first, gives two bases of it; the matrix between them is the `2 × 2`
associator with entries `± 1 / [2]` and `√[3] / [2]`.  Here it is stated without division and
without square roots, over any commutative ring `R` with loop value `δ = [2]`.

## Main definitions

* `IsTLPair δ e₁ e₂`: two elements of an `R`-algebra satisfying the Temperley–Lieb relations on
  three strands, `eᵢ ^ 2 = δ eᵢ`, `e₁ e₂ e₁ = e₁`, `e₂ e₁ e₂ = e₂`.  So `eᵢ = δ pᵢ` with `pᵢ` the
  projector of strands `i, i + 1` onto colour `0`.
* `IsTLPair.jw`: the cleared Jones–Wenzl element `[3] - δ (e₁ + e₂) + e₁ e₂ + e₂ e₁`, which is
  `[3]` times the projector `e_(3)` onto colour `3`.
* `IsTLPair.hook`: `δ (e₁ + e₂) - e₁ e₂ - e₂ e₁`, which is `[3]` times the complementary central
  idempotent `e_(2,1)`.
* `hookE₁ δ`, `hookE₂ δ`: the two generators on the hook module, as endomorphisms of `R × R`.
* `hookF δ`: the cleared associator, with values `[[1, [3]], [1, -1]]`: `[2]` times the `6j`
  symbol in the basis of unnormalised eigenvectors.

## Main results

* `IsTLPair.mul_compl_mul`: `e₁ (δ - e₂) e₁ = [3] e₁`.  With `e₁ e₂ e₁ = e₁` this says
  `p₁ p₂ p₁ = (1 / [2] ^ 2) p₁` and `p₁ (1 - p₂) p₁ = ([3] / [2] ^ 2) p₁`: the two squared
  `6j` weights, in any representation.
* `IsTLPair.jw_mul_jw`, `IsTLPair.hook_mul_hook`, `IsTLPair.jw_mul_hook`,
  `IsTLPair.jw_add_hook`: `jw` and `hook` are orthogonal, each is `[3]` times an idempotent, and
  they add up to `[3]`.
* `sum_hookF_mul_hookF`: `∑ j, F i j * F j k = [2] ^ 2 δ_{i k}`, the orthogonality relation of
  the `6j` symbol.
* `sum_hookF_smul_hookBasis₁`, `sum_hookF_smul_hookBasis₂`: `hookF` is the change of basis
  between the eigenvectors of `e₁` and those of `e₂`, up to the factor `δ`.
* `hookF_weights`: the squared weights are `1` and `[3]`, and they add up to `[2] ^ 2`.
* `sum_hookFSymm_mul`: with a square root `s` of `[3]`, the symmetric gauge `[[1, s], [s, -1]]`
  is `[2]` times an orthogonal change of basis.

The overall sign of the associator, and the sign of each basis vector, are gauge choices; the
squared weights and all statements about `IsTLPair` do not depend on them.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 2 (Jones–Wenzl
  projectors), Ch. 7 (recoupling theorem).
* [wenzl1987] H. Wenzl, *On sequences of projections*, C. R. Math. Rep. Acad. Sci. Canada 9
  (1987), 5–9.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset

variable {R : Type*} [CommRing R]

/-! ## Temperley–Lieb on three strands, in any representation -/

section Abstract

variable {A : Type*} [Ring A] [Algebra R A]

/-- Two elements of an `R`-algebra satisfying the relations of the Temperley–Lieb algebra on three
strands with loop value `δ`. -/
structure IsTLPair (δ : R) (e₁ e₂ : A) : Prop where
  /-- `e₁ ^ 2 = δ e₁`. -/
  sq₁ : e₁ * e₁ = δ • e₁
  /-- `e₂ ^ 2 = δ e₂`. -/
  sq₂ : e₂ * e₂ = δ • e₂
  /-- `e₁ e₂ e₁ = e₁`. -/
  mul₁ : e₁ * e₂ * e₁ = e₁
  /-- `e₂ e₁ e₂ = e₂`. -/
  mul₂ : e₂ * e₁ * e₂ = e₂

namespace IsTLPair

variable {δ : R} {e₁ e₂ : A}

/-- The relations are symmetric in the two generators. -/
theorem symm (h : IsTLPair δ e₁ e₂) : IsTLPair δ e₂ e₁ :=
  ⟨h.sq₂, h.sq₁, h.mul₂, h.mul₁⟩

/-- **The second squared weight.**  `e₁ (δ - e₂) e₁ = [3] e₁`: inside the colour-`0` channel of
strands `1, 2`, the colour-`2` channel of strands `2, 3` has weight `[3] / [2] ^ 2`. -/
theorem mul_compl_mul (h : IsTLPair δ e₁ e₂) :
    e₁ * (δ • (1 : A) - e₂) * e₁ = qInt δ 3 • e₁ := by
  have h1 : e₁ * (δ • (1 : A) - e₂) * e₁ = δ • (e₁ * e₁) - e₁ * e₂ * e₁ := by
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one]
  rw [h1, h.sq₁, h.mul₁, qInt_three]
  module

/-- The complement `δ - e₁` of `e₁` is `δ` times an idempotent. -/
theorem compl_mul_compl (h : IsTLPair δ e₁ e₂) :
    (δ • (1 : A) - e₁) * (δ • (1 : A) - e₁) = δ • (δ • (1 : A) - e₁) := by
  have h1 : (δ • (1 : A) - e₁) * (δ • (1 : A) - e₁)
      = δ • δ • (1 : A) - δ • e₁ - δ • e₁ + e₁ * e₁ := by
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
    module
  rw [h1, h.sq₁]
  module

/-- `e₁` annihilates its complement. -/
theorem mul_compl (h : IsTLPair δ e₁ e₂) : e₁ * (δ • (1 : A) - e₁) = 0 := by
  rw [mul_sub, mul_smul_comm, mul_one, h.sq₁, sub_self]

/-- The cleared Jones–Wenzl element on three strands, `[3] - δ (e₁ + e₂) + e₁ e₂ + e₂ e₁`.  It is
`[3]` times the Jones–Wenzl projector, the central idempotent `e_(3)`. -/
def jw (_ : IsTLPair δ e₁ e₂) : A :=
  qInt δ 3 • (1 : A) - δ • (e₁ + e₂) + (e₁ * e₂ + e₂ * e₁)

/-- The cleared hook element `δ (e₁ + e₂) - e₁ e₂ - e₂ e₁`.  It is `[3]` times the central
idempotent `e_(2,1)` of the Temperley–Lieb algebra on three strands. -/
def hook (_ : IsTLPair δ e₁ e₂) : A :=
  δ • (e₁ + e₂) - (e₁ * e₂ + e₂ * e₁)

/-- `jw + hook = [3]`: the cleared form of `e_(3) + e_(2,1) = 1`. -/
theorem jw_add_hook (h : IsTLPair δ e₁ e₂) : h.jw + h.hook = qInt δ 3 • (1 : A) := by
  simp only [jw, hook]; abel

/-- `e₁` annihilates the Jones–Wenzl element from the left. -/
theorem mul_jw (h : IsTLPair δ e₁ e₂) : e₁ * h.jw = 0 := by
  have h1 : e₁ * h.jw
      = qInt δ 3 • e₁ - δ • (e₁ * e₁) - δ • (e₁ * e₂) + e₁ * e₁ * e₂ + e₁ * e₂ * e₁ := by
    simp only [jw, mul_add, mul_sub, mul_smul_comm, mul_one, smul_add, mul_assoc]
    abel
  rw [h1, h.sq₁, h.mul₁, smul_mul_assoc, qInt_three]
  module

/-- `e₁` annihilates the Jones–Wenzl element from the right. -/
theorem jw_mul (h : IsTLPair δ e₁ e₂) : h.jw * e₁ = 0 := by
  have h1 : h.jw * e₁
      = qInt δ 3 • e₁ - δ • (e₁ * e₁) - δ • (e₂ * e₁) + e₁ * e₂ * e₁ + e₂ * (e₁ * e₁) := by
    simp only [jw, add_mul, sub_mul, smul_mul_assoc, one_mul, smul_add, mul_assoc]
    abel
  rw [h1, h.sq₁, h.mul₁, mul_smul_comm, qInt_three]
  module

/-- `e₂` annihilates the Jones–Wenzl element from the left. -/
theorem mul_jw' (h : IsTLPair δ e₁ e₂) : e₂ * h.jw = 0 := by
  have h1 : e₂ * h.jw
      = qInt δ 3 • e₂ - δ • (e₂ * e₁) - δ • (e₂ * e₂) + e₂ * e₁ * e₂ + e₂ * e₂ * e₁ := by
    simp only [jw, mul_add, mul_sub, mul_smul_comm, mul_one, smul_add, mul_assoc]
    abel
  rw [h1, h.sq₂, h.mul₂, smul_mul_assoc, qInt_three]
  module

/-- `e₂` annihilates the Jones–Wenzl element from the right. -/
theorem jw_mul' (h : IsTLPair δ e₁ e₂) : h.jw * e₂ = 0 := by
  have h1 : h.jw * e₂
      = qInt δ 3 • e₂ - δ • (e₁ * e₂) - δ • (e₂ * e₂) + e₁ * (e₂ * e₂) + e₂ * e₁ * e₂ := by
    simp only [jw, add_mul, sub_mul, smul_mul_assoc, one_mul, smul_add, mul_assoc]
    abel
  rw [h1, h.sq₂, h.mul₂, mul_smul_comm, qInt_three]
  module

/-- **The Jones–Wenzl element is `[3]` times an idempotent.** -/
theorem jw_mul_jw (h : IsTLPair δ e₁ e₂) : h.jw * h.jw = qInt δ 3 • h.jw := by
  have h1 : h.jw * h.jw = h.jw * (qInt δ 3 • (1 : A)) - δ • (h.jw * e₁ + h.jw * e₂)
      + (h.jw * e₁ * e₂ + h.jw * e₂ * e₁) := by
    conv_lhs => rw [show h.jw * h.jw
      = h.jw * (qInt δ 3 • (1 : A) - δ • (e₁ + e₂) + (e₁ * e₂ + e₂ * e₁)) from rfl]
    simp only [mul_add, mul_sub, mul_smul_comm, mul_assoc]
  rw [h1, h.jw_mul, h.jw_mul', mul_smul_comm, mul_one]
  simp

/-- **Orthogonality of `e_(3)` and `e_(2,1)`**, cleared: `jw * hook = 0`. -/
theorem jw_mul_hook (h : IsTLPair δ e₁ e₂) : h.jw * h.hook = 0 := by
  have h1 : h.jw * h.hook
      = δ • (h.jw * e₁ + h.jw * e₂) - (h.jw * e₁ * e₂ + h.jw * e₂ * e₁) := by
    conv_lhs => rw [show h.jw * h.hook = h.jw * (δ • (e₁ + e₂) - (e₁ * e₂ + e₂ * e₁)) from rfl]
    simp only [mul_add, mul_sub, mul_smul_comm, mul_assoc]
  rw [h1, h.jw_mul, h.jw_mul']
  simp

/-- `hook * jw = 0`. -/
theorem hook_mul_jw (h : IsTLPair δ e₁ e₂) : h.hook * h.jw = 0 := by
  have h1 : h.hook * h.jw
      = δ • (e₁ * h.jw + e₂ * h.jw) - (e₁ * (e₂ * h.jw) + e₂ * (e₁ * h.jw)) := by
    conv_lhs => rw [show h.hook * h.jw = (δ • (e₁ + e₂) - (e₁ * e₂ + e₂ * e₁)) * h.jw from rfl]
    simp only [add_mul, sub_mul, smul_mul_assoc, mul_assoc]
  rw [h1, h.mul_jw, h.mul_jw']
  simp

/-- **The hook element is `[3]` times an idempotent.** -/
theorem hook_mul_hook (h : IsTLPair δ e₁ e₂) : h.hook * h.hook = qInt δ 3 • h.hook := by
  have h1 : h.hook = qInt δ 3 • (1 : A) - h.jw := by
    rw [← h.jw_add_hook]; abel
  have h2 : h.hook * h.hook = qInt δ 3 • h.hook - h.jw * h.hook := by
    conv_lhs => rw [h1]
    rw [sub_mul, smul_mul_assoc, one_mul, ← h1]
  rw [h2, h.jw_mul_hook, sub_zero]

/-- The hook element acts on `e₁` as the scalar `[3]`, from the left. -/
theorem hook_mul (h : IsTLPair δ e₁ e₂) : h.hook * e₁ = qInt δ 3 • e₁ := by
  have h1 : h.hook = qInt δ 3 • (1 : A) - h.jw := by
    rw [← h.jw_add_hook]; abel
  rw [h1, sub_mul, h.jw_mul, smul_mul_assoc, one_mul, sub_zero]

/-- The hook element acts on `e₁` as the scalar `[3]`, from the right; so it commutes with `e₁`. -/
theorem mul_hook (h : IsTLPair δ e₁ e₂) : e₁ * h.hook = qInt δ 3 • e₁ := by
  have h1 : h.hook = qInt δ 3 • (1 : A) - h.jw := by
    rw [← h.jw_add_hook]; abel
  rw [h1, mul_sub, h.mul_jw, mul_smul_comm, mul_one, sub_zero]

end IsTLPair

end Abstract

/-! ## The hook module

The two-dimensional module of the Temperley–Lieb algebra on three strands, `R × R` with the two cup
diagrams as coordinates, stated with endomorphisms (no matrices). -/

/-- The generator `e₁` on the hook module `R × R`: `(x, y) ↦ (δ x + y, 0)`. -/
def hookE₁ (δ : R) : Module.End R (R × R) :=
  LinearMap.inl R R R ∘ₗ (δ • LinearMap.fst R R R + LinearMap.snd R R R)

/-- The generator `e₂` on the hook module `R × R`: `(x, y) ↦ (0, x + δ y)`. -/
def hookE₂ (δ : R) : Module.End R (R × R) :=
  LinearMap.inr R R R ∘ₗ (LinearMap.fst R R R + δ • LinearMap.snd R R R)

@[simp] theorem hookE₁_apply (δ : R) (v : R × R) : hookE₁ δ v = (δ * v.1 + v.2, 0) := by
  simp [hookE₁]

@[simp] theorem hookE₂_apply (δ : R) (v : R × R) : hookE₂ δ v = (0, v.1 + δ * v.2) := by
  simp [hookE₂]

/-- The hook module is a representation of the Temperley–Lieb algebra on three strands. -/
theorem isTLPair_hook (δ : R) : IsTLPair δ (hookE₁ δ) (hookE₂ δ) where
  sq₁ := by
    refine LinearMap.ext fun v => ?_
    simp [Module.End.mul_apply]
  sq₂ := by
    refine LinearMap.ext fun v => ?_
    simp [Module.End.mul_apply]
  mul₁ := by
    refine LinearMap.ext fun v => ?_
    simp [Module.End.mul_apply]
  mul₂ := by
    refine LinearMap.ext fun v => ?_
    simp [Module.End.mul_apply]

/-- On the hook module the Jones–Wenzl element vanishes: the hook carries no colour `3`. -/
theorem jw_hook_eq_zero (δ : R) : (isTLPair_hook δ).jw = 0 := by
  refine LinearMap.ext fun v => ?_
  simp [IsTLPair.jw, Module.End.mul_apply, Prod.ext_iff, qInt_three]
  constructor <;> ring

/-- On the hook module the hook element is the scalar `[3]`. -/
theorem hook_hook_eq (δ : R) :
    (isTLPair_hook δ).hook = qInt δ 3 • (1 : Module.End R (R × R)) := by
  have h := (isTLPair_hook δ).jw_add_hook
  rw [jw_hook_eq_zero, zero_add] at h
  exact h

/-- Eigenvectors of `e₁` on the hook module: index `0` is colour `0` on strands `1, 2`
(eigenvalue `δ`), index `1` is colour `2` (eigenvalue `0`). -/
def hookBasis₁ (δ : R) : Fin 2 → R × R := ![(1, 0), (-1, δ)]

/-- Eigenvectors of `e₂` on the hook module: index `0` is colour `0` on strands `2, 3`
(eigenvalue `δ`), index `1` is colour `2` (eigenvalue `0`). -/
def hookBasis₂ (δ : R) : Fin 2 → R × R := ![(0, 1), (δ, -1)]

theorem hookE₁_hookBasis₁ (δ : R) :
    hookE₁ δ (hookBasis₁ δ 0) = δ • hookBasis₁ δ 0 ∧ hookE₁ δ (hookBasis₁ δ 1) = 0 := by
  constructor <;> simp [hookBasis₁]

theorem hookE₂_hookBasis₂ (δ : R) :
    hookE₂ δ (hookBasis₂ δ 0) = δ • hookBasis₂ δ 0 ∧ hookE₂ δ (hookBasis₂ δ 1) = 0 := by
  constructor <;> simp [hookBasis₂]

/-- **The cleared associator of three spin-`1/2` strands** on the hook: `[2]` times the quantum
`6j` symbol, as a function of the two intermediate colours (`0 ↦` colour `0`, `1 ↦` colour `2`),
in the bases `hookBasis₁`, `hookBasis₂`.  Its values are `[[1, [3]], [1, -1]]`. -/
def hookF (δ : R) : Fin 2 → Fin 2 → R := ![![1, qInt δ 3], ![1, -1]]

/-- `hookF` expands `δ` times the `e₂`-eigenvectors in the `e₁`-eigenvectors. -/
theorem sum_hookF_smul_hookBasis₁ (δ : R) (j : Fin 2) :
    ∑ i, hookF δ i j • hookBasis₁ δ i = δ • hookBasis₂ δ j := by
  fin_cases j <;>
    simp [Fin.sum_univ_two, hookF, hookBasis₁, hookBasis₂, Prod.ext_iff, qInt_three]
  ring

/-- `hookF` expands `δ` times the `e₁`-eigenvectors in the `e₂`-eigenvectors: the same
coefficients serve in both directions. -/
theorem sum_hookF_smul_hookBasis₂ (δ : R) (j : Fin 2) :
    ∑ i, hookF δ i j • hookBasis₂ δ i = δ • hookBasis₁ δ j := by
  fin_cases j <;>
    simp [Fin.sum_univ_two, hookF, hookBasis₁, hookBasis₂, Prod.ext_iff, qInt_three]
  ring

/-- **Orthogonality of the associator**, cleared: `∑ j, F i j * F j k = [2] ^ 2 δ_{i k}`. -/
theorem sum_hookF_mul_hookF (δ : R) (i k : Fin 2) :
    ∑ j, hookF δ i j * hookF δ j k = if i = k then qInt δ 2 ^ 2 else 0 := by
  fin_cases i <;> fin_cases k <;> simp [Fin.sum_univ_two, hookF, qInt_three]

/-- The diagonal values of the associator cancel: its trace is zero. -/
theorem sum_hookF_diag (δ : R) : ∑ i, hookF δ i i = 0 := by
  simp [Fin.sum_univ_two, hookF]

/-- **The squared weights.**  The products `F i j * F j i` are `1` on the diagonal and `[3]` off
it, and each row adds up to `[2] ^ 2`. -/
theorem hookF_weights (δ : R) :
    hookF δ 0 0 * hookF δ 0 0 = 1 ∧ hookF δ 0 1 * hookF δ 1 0 = qInt δ 3 ∧
    hookF δ 1 1 * hookF δ 1 1 = 1 ∧
    ∀ i, ∑ j, hookF δ i j * hookF δ j i = qInt δ 2 ^ 2 := by
  refine ⟨?_, ?_, ?_, fun i => ?_⟩
  · simp [hookF]
  · simp [hookF]
  · simp [hookF]
  · rw [sum_hookF_mul_hookF, if_pos rfl]

/-- **Quotient form.**  Where `[2] = δ` has an inverse `u`, the normalised associator
`u * hookF` satisfies the orthogonality relation with right-hand side `δ_{i k}`. -/
theorem sum_normalised_hookF (δ u : R) (hu : u * δ = 1) (i k : Fin 2) :
    ∑ j, (u * hookF δ i j) * (u * hookF δ j k) = if i = k then 1 else 0 := by
  have h : ∑ j, (u * hookF δ i j) * (u * hookF δ j k)
      = u * u * ∑ j, hookF δ i j * hookF δ j k := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
  rw [h, sum_hookF_mul_hookF]
  split_ifs
  · rw [qInt_two]; linear_combination (u * δ + 1) * hu
  · simp

/-- The associator in the symmetric gauge, for a square root `s` of `[3]`: values
`[[1, s], [s, -1]]`. -/
def hookFSymm (s : R) : Fin 2 → Fin 2 → R := ![![1, s], ![s, -1]]

theorem hookFSymm_symm (s : R) (i j : Fin 2) : hookFSymm s i j = hookFSymm s j i := by
  fin_cases i <;> fin_cases j <;> simp [hookFSymm]

/-- **Unitarity in the symmetric gauge**, cleared: `∑ j, F j i * F j k = [2] ^ 2 δ_{i k}`. -/
theorem sum_hookFSymm_mul (δ s : R) (hs : s * s = qInt δ 3) (i k : Fin 2) :
    ∑ j, hookFSymm s j i * hookFSymm s j k = if i = k then qInt δ 2 ^ 2 else 0 := by
  have hs' : s ^ 2 = δ ^ 2 - 1 := by rw [pow_two, hs, qInt_three]
  fin_cases i <;> fin_cases k <;> simp [Fin.sum_univ_two, hookFSymm] <;>
    linear_combination hs'

end MathlibExt.QuantumSixJ
