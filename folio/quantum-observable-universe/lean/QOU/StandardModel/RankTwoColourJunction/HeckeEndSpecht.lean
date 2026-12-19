import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Hecke crossings on `V^{⊗3}` as `Module.End`, and Specht vectors

First step of restating `BlockBraidCore` without `Matrix` (owner card 2026-12-19,
"Restate on End of the tensor"; bean `qou-ijqk`).

* `hecke x` is the Jimbo generator on `R^n ⊗ R^n` in the polynomial normalisation
  `Ť = x · Ř`: `e_i ⊗ e_i ↦ x² e_i ⊗ e_i`; for `i < j`, `e_i ⊗ e_j ↦ x e_j ⊗ e_i`; for `i > j`,
  `e_i ⊗ e_j ↦ x e_j ⊗ e_i + (x² - 1) e_i ⊗ e_j`. Its eigenvalues are `x²` and `-1`.
* `cross0`, `cross1` are the two crossings on `(R^n ⊗ R^n) ⊗ R^n`.
* `sV1, sV2` (in `V^{⊗3}`, `V = R^2`, weight `(2,1)`) and `sW1, sW2` (in `W^{⊗3}`, `W = R^3`,
  weight `(1,1,1)`) span a copy of the `(2,1)` Specht module: on `(s₁, s₂)` the crossings act by
  `T₀ = [[x², x], [0, -1]]` and `T₁ = [[-1, 0], [x, x²]]` (columns), which is `x` times the
  repository's `stdGen0`, `stdGen1`. These are the test vectors for the faithfulness step.

Everything is over a generic commutative ring; no `Matrix`, no field, no ordering.
-/

open TensorProduct

namespace QOU.StandardModel.RankTwoColourJunction.EndForm

variable {R : Type*} [CommRing R] {n : ℕ}

/-- Basis vector `e_i` of `Fin n → R`. -/
abbrev e (R : Type*) [CommRing R] {n : ℕ} (i : Fin n) : Fin n → R := Pi.single i 1

/-- Image of `e_i ⊗ e_j` under `x · Ř` (Jimbo, polynomial normalisation). -/
noncomputable def heckeImg (x : R) (ij : Fin n × Fin n) : (Fin n → R) ⊗[R] (Fin n → R) :=
  if ij.1 = ij.2 then (x ^ 2) • (e R ij.1 ⊗ₜ e R ij.2)
  else if ij.1 < ij.2 then x • (e R ij.2 ⊗ₜ e R ij.1)
  else x • (e R ij.2 ⊗ₜ e R ij.1) + (x ^ 2 - 1) • (e R ij.1 ⊗ₜ e R ij.2)

noncomputable def hecke (x : R) : Module.End R ((Fin n → R) ⊗[R] (Fin n → R)) :=
  ((Pi.basisFun R (Fin n)).tensorProduct (Pi.basisFun R (Fin n))).constr R (heckeImg x)

@[simp] theorem hecke_tmul (x : R) (i j : Fin n) :
    hecke x (e R i ⊗ₜ e R j) = heckeImg x (i, j) := by
  have := ((Pi.basisFun R (Fin n)).tensorProduct (Pi.basisFun R (Fin n))).constr_basis R
    (heckeImg x) (i, j)
  simpa [hecke, Module.Basis.tensorProduct_apply] using this


/-- Three tensor factors, bracketed `(V ⊗ V) ⊗ V`. -/
abbrev T3 (R : Type*) [CommRing R] (n : ℕ) :=
  ((Fin n → R) ⊗[R] (Fin n → R)) ⊗[R] (Fin n → R)

/-- First crossing on `V^3`. -/
noncomputable def cross0 (x : R) : Module.End R (T3 R n) := (hecke x).rTensor _

/-- Second crossing on `V^3`, conjugated through the associator. -/
noncomputable def cross1 (x : R) : Module.End R (T3 R n) :=
  (TensorProduct.assoc R _ _ _).symm.toLinearMap ∘ₗ (hecke x).lTensor _ ∘ₗ
    (TensorProduct.assoc R _ _ _).toLinearMap

@[simp] theorem cross0_tmul (x : R) (a b c : Fin n) :
    cross0 x (e R a ⊗ₜ e R b ⊗ₜ e R c) = heckeImg x (a, b) ⊗ₜ e R c := by
  simp [cross0]

theorem cross1_tmul (x : R) (a b c : Fin n) :
    cross1 x (e R a ⊗ₜ e R b ⊗ₜ e R c) =
      (TensorProduct.assoc R _ _ _).symm (e R a ⊗ₜ heckeImg x (b, c)) := by
  simp [cross1]

/-- `w a b c = e_a ⊗ e_b ⊗ e_c`. -/
abbrev w (R : Type*) [CommRing R] {n : ℕ} (a b c : Fin n) : T3 R n := e R a ⊗ₜ e R b ⊗ₜ e R c

/-- Specht vectors in `V^3`, `V = R^2`, weight `(2,1)`. -/
noncomputable def sV1 (x : R) : T3 R 2 := (-(x * (x ^ 2 + 1))) • w R 0 0 1 + w R 0 1 0 + x • w R 1 0 0
noncomputable def sV2 (x : R) : T3 R 2 := (-(x ^ 2)) • w R 0 0 1 + (-(x ^ 3)) • w R 0 1 0 + (x ^ 2 + 1) • w R 1 0 0

theorem cross0_sV1 (x : R) : cross0 x (sV1 x) = x ^ 2 • sV1 x := by
  simp only [sV1, w, map_add, map_smul, map_neg, cross0_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    add_tmul, smul_add, smul_smul, smul_neg, ← smul_tmul', tmul_add]
  module

theorem cross1_sV1 (x : R) : cross1 x (sV1 x) = -sV1 x + x • sV2 x := by
  simp only [sV1, sV2, w, map_add, map_smul, map_neg, cross1_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    tmul_add, tmul_smul, map_add, map_smul, TensorProduct.assoc_symm_tmul, smul_add, smul_smul, smul_neg]
  module

theorem cross0_sV2 (x : R) : cross0 x (sV2 x) = x • sV1 x - sV2 x := by
  simp only [sV1, sV2, w, map_add, map_smul, map_neg, cross0_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    add_tmul, smul_add, smul_smul, smul_neg, ← smul_tmul', tmul_add]
  module

theorem cross1_sV2 (x : R) : cross1 x (sV2 x) = x ^ 2 • sV2 x := by
  simp only [sV2, w, map_add, map_smul, map_neg, cross1_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    tmul_add, tmul_smul, map_add, map_smul, TensorProduct.assoc_symm_tmul, smul_add, smul_smul, smul_neg]
  module


/-- Specht vectors in `W^3`, `W = R^3`, weight `(1,1,1)`, shape `(2,1)`. -/
noncomputable def sW1 (x : R) : T3 R 3 :=
  (-x) • w R 0 1 2 + (1 - x ^ 2) • w R 0 2 1 + (-(x ^ 2)) • w R 1 0 2 + x • w R 1 2 0 +
    (x * (1 - x ^ 2)) • w R 2 0 1 + x ^ 2 • w R 2 1 0
noncomputable def sW2 (x : R) : T3 R 3 :=
  (-(x ^ 2)) • w R 0 1 2 + (-(x ^ 3)) • w R 0 2 1 + w R 2 0 1 + x • w R 2 1 0

theorem cross0_sW1 (x : R) : cross0 x (sW1 x) = x ^ 2 • sW1 x := by
  simp only [sW1, w, map_add, map_smul, cross0_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    add_tmul, smul_add, smul_smul, smul_neg, ← smul_tmul', tmul_add]
  module

theorem cross1_sW1 (x : R) : cross1 x (sW1 x) = -sW1 x + x • sW2 x := by
  simp only [sW1, sW2, w, map_add, map_smul, cross1_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    tmul_add, tmul_smul, map_add, map_smul, TensorProduct.assoc_symm_tmul, smul_add, smul_smul, smul_neg]
  module

theorem cross0_sW2 (x : R) : cross0 x (sW2 x) = x • sW1 x - sW2 x := by
  simp only [sW1, sW2, w, map_add, map_smul, cross0_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    add_tmul, smul_add, smul_smul, smul_neg, ← smul_tmul', tmul_add]
  module

theorem cross1_sW2 (x : R) : cross1 x (sW2 x) = x ^ 2 • sW2 x := by
  simp only [sW2, w, map_add, map_smul, cross1_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    tmul_add, tmul_smul, map_add, map_smul, TensorProduct.assoc_symm_tmul, smul_add, smul_smul, smul_neg]
  module

end QOU.StandardModel.RankTwoColourJunction.EndForm
