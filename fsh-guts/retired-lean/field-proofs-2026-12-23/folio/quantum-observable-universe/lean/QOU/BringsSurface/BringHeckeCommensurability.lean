/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.Field.Defs
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Hecke group `H₄` commensurability with `PSL(2, ℤ)` through `Γ₀(2)`

Route 2 of the O'Hara selection question (beans `qou-99qc`, `qou-pzsi`):
the exact matrix facts behind `computations/probes/bring_route2/`.

* (L1) Conjugating the Hecke group `H₄ = ⟨S, U⟩` (`S : z ↦ -1/z`, `U : z ↦ z + rt2`)
  by `D = diag(1, rt2)` (`rt2^2 = 2`) sends `U` to the integral translation `T` and `S`
  to the Fricke involution `W₂ : z ↦ -1/(2z)` (projectively), and `W₂ T W₂⁻¹` is the
  lower-triangular generator of `Γ₀(2)`. So `H₄` is commensurable with `PSL(2, ℤ)`
  through `Γ₀(2)`.
* (L2) Under `σ₀ ↦ [[1, 1], [0, 1]]`, `σ₁ ↦ [[1, 0], [-1, 1]]`, the γγ core
  `(σ₀σ₁)³` maps to `-1`, so it is invisible in `PSL(2, ℤ)`.

**Base ring (§7c, bean `qou-dk7p`).** (L2) works over any `[CommRing R]`; (L1) works
algebraically over any characteristic-zero field `[Field K] [CharZero K]` carrying a
root `rt2 : K` with `rt2 ^ 2 = 2` (e.g. `ℚ(√2)`), with zero `ℝ` completion or
`Real.sqrt` imports.
-/

namespace QOU.BringHecke

open Matrix

section L2

variable {R : Type*} [CommRing R]

/-- Image of `σ₀`. -/
def tGen : Matrix (Fin 2) (Fin 2) R := !![1, 1; 0, 1]

/-- Image of `σ₁`. -/
def lGen : Matrix (Fin 2) (Fin 2) R := !![1, 0; -1, 1]

/-- (L2) The γγ core `(σ₀σ₁)³` maps to `-1`. -/
theorem gammaGamma_core_eq_neg_one :
    (tGen * lGen * (tGen * lGen) * (tGen * lGen) : Matrix (Fin 2) (Fin 2) R) = -1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [tGen, lGen, Matrix.mul_apply, Fin.sum_univ_two]

/-- The image of `σ₀σ₁` is not `±1`, so the core is a nontrivial element of
`SL(2, ℤ)` whose image in `PSL(2, ℤ)` is trivial. -/
theorem tl_ne_one [Nontrivial R] :
    (tGen * lGen : Matrix (Fin 2) (Fin 2) R) ≠ 1 := by
  intro h
  have := congrFun (congrFun h 0) 1
  simp [tGen, lGen, Matrix.mul_apply, Fin.sum_univ_two] at this

end L2

section L1

variable {K : Type*} [Field K] [CharZero K]

/-- `D = diag(1, rt2)`, the Möbius rescaling `z ↦ z / rt2`. -/
def dMat (rt2 : K) : Matrix (Fin 2) (Fin 2) K := !![1, 0; 0, rt2]

/-- `D⁻¹ = diag(1, rt2⁻¹)`. -/
def dInv (rt2 : K) : Matrix (Fin 2) (Fin 2) K := !![1, 0; 0, rt2⁻¹]

/-- Hecke translation `U : z ↦ z + rt2`. -/
def uHecke (rt2 : K) : Matrix (Fin 2) (Fin 2) K := !![1, rt2; 0, 1]

/-- Hecke inversion `S : z ↦ -1/z`. -/
def sHecke : Matrix (Fin 2) (Fin 2) K := !![0, -1; 1, 0]

/-- Fricke involution `W₂ : z ↦ -1/(2z)`, as the integral matrix `[[0, -1], [2, 0]]`. -/
def fricke : Matrix (Fin 2) (Fin 2) K := !![0, -1; 2, 0]

/-- Any square root of `2` in a characteristic-zero field is nonzero. -/
theorem rt2_ne_zero {rt2 : K} (hrt2 : rt2 ^ 2 = 2) : rt2 ≠ 0 := by
  intro h0
  rw [h0, zero_pow (by decide)] at hrt2
  exact two_ne_zero hrt2.symm

/-- `D⁻¹ D = 1`. -/
theorem dInv_mul_d {rt2 : K} (hrt2 : rt2 ^ 2 = 2) : dInv rt2 * dMat rt2 = 1 := by
  have hne : rt2 ≠ 0 := rt2_ne_zero hrt2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [dInv, dMat, Matrix.mul_apply, Fin.sum_univ_two, hne]

/-- (L1a) `D U D⁻¹ = T`: the Hecke translation by `rt2` becomes translation by `1`. -/
theorem conj_uHecke {rt2 : K} (hrt2 : rt2 ^ 2 = 2) :
    dMat rt2 * uHecke rt2 * dInv rt2 = !![1, 1; 0, 1] := by
  have hne : rt2 ≠ 0 := rt2_ne_zero hrt2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [dMat, uHecke, dInv, Matrix.mul_apply, Fin.sum_univ_two, hne]

/-- (L1b) `D S D⁻¹ = rt2⁻¹ · W₂`: `S` becomes the Fricke involution projectively. -/
theorem conj_sHecke {rt2 : K} (hrt2 : rt2 ^ 2 = 2) :
    dMat rt2 * sHecke * dInv rt2 = rt2⁻¹ • fricke := by
  have hne : rt2 ≠ 0 := rt2_ne_zero hrt2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [dMat, sHecke, dInv, fricke, Matrix.mul_apply, Fin.sum_univ_two]
  field_simp [hne]
  linear_combination hrt2

omit [CharZero K] in
/-- (L1c) `W₂ T W₂ = -2 · [[1, 0], [-2, 1]]`: conjugating the integral translation by
the Fricke involution gives, projectively, the lower generator of `Γ₀(2)`. -/
theorem fricke_conj_T :
    (fricke : Matrix (Fin 2) (Fin 2) K) * !![1, 1; 0, 1] * fricke = (-2 : K) • !![1, 0; -2, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [fricke, Matrix.mul_apply, Fin.sum_univ_two]

end L1

end QOU.BringHecke
