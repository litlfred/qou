/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# One thermal mode from the photon's two polarisation lines

Premise B of the two-loop audit of 2026-12-23 asks for one Bose mode. The paper's photon has two
polarisation lines: the eigenlines of its action on the two-dimensional block
(`QOU.StandardModel.PhotonPolarization.eigenlines`). This file counts the thermal modes that a Gibbs
density built from the photon gives on that block. Work in the basis of the two lines, so that an
operator on the block is a `2 × 2` matrix over a domain `R`.

1. `commute_diagonal_iff`: if the two lines have different eigenvalues `l₁ ≠ l₂`, an operator commutes
   with the photon exactly when it is diagonal in this basis. So a Gibbs density that is a function of
   the photon is `D = diag(a, b)`.
2. `modular_eigen_iff`: if `b = λ a` with `a ≠ 0`, `λ ≠ 0` and `λ² ≠ 1`, an operator `x` satisfies the
   modular relation `D x = λ x D` exactly when `x = c E₂₁`. The eigenspace has rank one: one mode, the
   winding from the first line to the second (`QOU.Core.ModularSlotWeight` has `λ = q⁻²` from the
   Markov condition).
3. `modular_eigen_inv_iff`: the eigenvalue `λ⁻¹`, written as `λ D x = x D`, gives `x = c E₁₂`, the
   adjoint of that winding: the same oscillator, not a second one.
4. `modular_eigen_one_iff`: the eigenvalue `1` gives the diagonal operators, the density's own
   occupation numbers, which carry no winding.

So two lines give one oscillator. The count is that of positive roots of `sl₂`; no plane, no time
direction and no gauge condition enters.

What stays a premise: that the two-loop line *is* the modular winding between the photon's two
polarisation lines, with a Gibbs density that is a function of the photon. This file does not give
the momentum dependence `E = |p|` over a plane (premise C). No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Core.PhotonPolarisationModularMode

open Matrix

variable {R : Type*} [CommRing R] [IsDomain R]

/-- The density in the basis of the two polarisation lines. -/
def dens (a b : R) : Matrix (Fin 2) (Fin 2) R := !![a, 0; 0, b]

/-- The winding from the first line to the second. -/
def E21 : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]

/-- The winding from the second line to the first. -/
def E12 : Matrix (Fin 2) (Fin 2) R := !![0, 1; 0, 0]

omit [CommRing R] [IsDomain R] in
private theorem ext_iff₂ {x y : Matrix (Fin 2) (Fin 2) R} :
    x = y ↔ x 0 0 = y 0 0 ∧ x 0 1 = y 0 1 ∧ x 1 0 = y 1 0 ∧ x 1 1 = y 1 1 := by
  constructor
  · rintro rfl; exact ⟨rfl, rfl, rfl, rfl⟩
  · rintro ⟨h1, h2, h3, h4⟩
    ext i j; fin_cases i <;> fin_cases j <;> assumption

omit [IsDomain R] in
private theorem dens_mul (a b : R) (x : Matrix (Fin 2) (Fin 2) R) :
    dens a b * x = !![a * x 0 0, a * x 0 1; b * x 1 0, b * x 1 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dens, Matrix.mul_apply, Fin.sum_univ_two]

omit [IsDomain R] in
private theorem mul_dens (a b : R) (x : Matrix (Fin 2) (Fin 2) R) :
    x * dens a b = !![x 0 0 * a, x 0 1 * b; x 1 0 * a, x 1 1 * b] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dens, Matrix.mul_apply, Fin.sum_univ_two]

/-- **Commuting with the photon means diagonal.** With distinct eigenvalues on the two lines, `x`
commutes with `diag(l₁, l₂)` exactly when its off-diagonal entries vanish. -/
theorem commute_diagonal_iff {l₁ l₂ : R} (hl : l₁ ≠ l₂) (x : Matrix (Fin 2) (Fin 2) R) :
    dens l₁ l₂ * x = x * dens l₁ l₂ ↔ x 0 1 = 0 ∧ x 1 0 = 0 := by
  rw [dens_mul, mul_dens, ext_iff₂]
  simp only [of_apply, cons_val', cons_val_zero, cons_val_one, empty_val', cons_val_fin_one,
    Fin.isValue]
  have hs : l₁ - l₂ ≠ 0 := sub_ne_zero.mpr hl
  constructor
  · rintro ⟨-, h2, h3, -⟩
    refine ⟨?_, ?_⟩
    · have : (l₁ - l₂) * x 0 1 = 0 := by linear_combination h2
      exact (mul_eq_zero.mp this).resolve_left hs
    · have : (l₁ - l₂) * x 1 0 = 0 := by linear_combination -h3
      exact (mul_eq_zero.mp this).resolve_left hs
  · rintro ⟨h2, h3⟩
    refine ⟨by ring, ?_, ?_, by ring⟩ <;> simp [h2, h3]

/-- **One mode.** With `b = λ a`, the operators with `D x = λ x D` are exactly the multiples of the
winding `E₂₁`. -/
theorem modular_eigen_iff {a l : R} (ha : a ≠ 0) (hl : l ≠ 0) (hl2 : l ^ 2 ≠ 1)
    (x : Matrix (Fin 2) (Fin 2) R) :
    dens a (l * a) * x = l • (x * dens a (l * a)) ↔ ∃ c : R, x = c • E21 := by
  have h1 : (1 : R) - l ≠ 0 := by
    intro h; apply hl2; have : l = 1 := by linear_combination -h
    rw [this]; ring
  have h2 : (1 : R) - l ^ 2 ≠ 0 := sub_ne_zero.mpr (Ne.symm hl2)
  rw [dens_mul, mul_dens]
  constructor
  · intro h
    rw [ext_iff₂] at h
    simp only [smul_apply, of_apply, cons_val', cons_val_zero, cons_val_one, empty_val',
      cons_val_fin_one, Fin.isValue, smul_eq_mul] at h
    obtain ⟨e1, e2, -, e4⟩ := h
    refine ⟨x 1 0, ?_⟩
    rw [ext_iff₂]
    simp only [E21, smul_apply, of_apply, cons_val', cons_val_zero, cons_val_one, empty_val',
      cons_val_fin_one, Fin.isValue, smul_eq_mul, mul_zero, mul_one]
    refine ⟨?_, ?_, trivial, ?_⟩
    · have : ((1 - l) * a) * x 0 0 = 0 := by linear_combination e1
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h1 ha)
    · have : ((1 - l ^ 2) * a) * x 0 1 = 0 := by linear_combination e2
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h2 ha)
    · have : ((1 - l) * l * a) * x 1 1 = 0 := by linear_combination e4
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero (mul_ne_zero h1 hl) ha)
  · rintro ⟨c, rfl⟩
    rw [ext_iff₂]
    simp [E21]
    ring

/-- **The adjoint winding.** The eigenvalue `λ⁻¹`, written without an inverse as `λ D x = x D`,
gives exactly the multiples of `E₁₂`. -/
theorem modular_eigen_inv_iff {a l : R} (ha : a ≠ 0) (hl : l ≠ 0) (hl2 : l ^ 2 ≠ 1)
    (x : Matrix (Fin 2) (Fin 2) R) :
    l • (dens a (l * a) * x) = x * dens a (l * a) ↔ ∃ c : R, x = c • E12 := by
  have h1 : (1 : R) - l ≠ 0 := by
    intro h; apply hl2; have : l = 1 := by linear_combination -h
    rw [this]; ring
  have h2 : (1 : R) - l ^ 2 ≠ 0 := sub_ne_zero.mpr (Ne.symm hl2)
  rw [dens_mul, mul_dens]
  constructor
  · intro h
    rw [ext_iff₂] at h
    simp only [smul_apply, of_apply, cons_val', cons_val_zero, cons_val_one, empty_val',
      cons_val_fin_one, Fin.isValue, smul_eq_mul] at h
    obtain ⟨e1, -, e3, e4⟩ := h
    refine ⟨x 0 1, ?_⟩
    rw [ext_iff₂]
    simp only [E12, smul_apply, of_apply, cons_val', cons_val_zero, cons_val_one, empty_val',
      cons_val_fin_one, Fin.isValue, smul_eq_mul, mul_zero, mul_one]
    refine ⟨?_, trivial, ?_, ?_⟩
    · have : ((1 - l) * a) * x 0 0 = 0 := by linear_combination -e1
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h1 ha)
    · have : ((1 - l ^ 2) * a) * x 1 0 = 0 := by linear_combination -e3
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h2 ha)
    · have : ((1 - l) * l * a) * x 1 1 = 0 := by linear_combination -e4
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero (mul_ne_zero h1 hl) ha)
  · rintro ⟨c, rfl⟩
    rw [ext_iff₂]
    simp [E12]
    ring

/-- **No winding at eigenvalue one.** The operators that commute with the density are the diagonal
ones: the occupation numbers of the two lines. -/
theorem modular_eigen_one_iff {a l : R} (ha : a ≠ 0) (hl : l ^ 2 ≠ 1)
    (x : Matrix (Fin 2) (Fin 2) R) :
    dens a (l * a) * x = x * dens a (l * a) ↔ x 0 1 = 0 ∧ x 1 0 = 0 := by
  apply commute_diagonal_iff
  intro h
  apply hl
  have : (1 - l) * a = 0 := by linear_combination h
  have hl1 : 1 - l = 0 := (mul_eq_zero.mp this).resolve_right ha
  have : l = 1 := by linear_combination -hl1
  rw [this]; ring


end QOU.Core.PhotonPolarisationModularMode
