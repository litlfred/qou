/-
  The photon vertex `V = σ₁σ₂⁻¹` on the two-dimensional (2,1) module and its
  cubic relation.

  Part 1 is the generic 2×2 Cayley–Hamilton statement: a matrix `M` over a
  commutative ring with `det M = 1` satisfies `M² = (tr M)·M − 1`, so the
  traces `tr (Mᵏ)` obey the Chebyshev recursion
  `tr (M^(k+2)) = tr M · tr (M^(k+1)) − tr (Mᵏ)` with `tr (M⁰) = 2`.

  Part 2 is the concrete vertex.  With `q` a unit (`q * qi = 1`) and
  `δ = q + qi`, the Temperley–Lieb generators on the standard 2-dim module are
  `E₁ = !![δ, 1; 0, 0]`, `E₂ = !![0, 0; 1, δ]` (`Eᵢ² = δEᵢ`, `E₁E₂E₁ = E₁`,
  `E₂E₁E₂ = E₂`).  The Hecke generators are `σᵢ = q − Eᵢ` with inverse
  `σᵢ⁻¹ = qi − Eᵢ`.  The vertex `V = σ₁ σ₂⁻¹` has `det V = 1` and
  `tr V = −(1 + x)` with `x = (q − qi)²`, hence
  `V³ = 1 + x·(V − V²)` and `tr (V³) = 2 − 3x² − x³`.

  Generic over `{R : Type*} [CommRing R]`: no ordering, no square roots.
  General mathematics only: no measured number enters any statement.

  Ref: [leitner2026] chapter "Braids and knots", photon vertex `σ₀σ₁⁻¹`.
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module

namespace QOU.Confinement

open Matrix

variable {R : Type*} [CommRing R]

/-! ### Part 1: generic 2×2 Cayley–Hamilton with determinant one -/

/-- Cayley–Hamilton for a 2×2 matrix of determinant one:
`M² = (tr M) • M − 1`. -/
theorem sq_eq_trace_smul_sub_one_of_det_eq_one
    (M : Matrix (Fin 2) (Fin 2) R) (h : M.det = 1) :
    M ^ 2 = M.trace • M - 1 := by
  rw [Matrix.det_fin_two] at h
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sq, Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two] <;>
    first | ring1 | linear_combination h | linear_combination (-1 : R) * h

/-- The power form of Cayley–Hamilton:
`M^(k+2) = (tr M) • M^(k+1) − M^k` for `det M = 1`. -/
theorem pow_add_two_of_det_eq_one
    (M : Matrix (Fin 2) (Fin 2) R) (h : M.det = 1) (k : ℕ) :
    M ^ (k + 2) = M.trace • M ^ (k + 1) - M ^ k := by
  rw [pow_add, sq_eq_trace_smul_sub_one_of_det_eq_one M h, mul_sub,
    Matrix.mul_smul, mul_one, ← pow_succ]

/-- Chebyshev recursion for the traces of powers of a determinant-one
2×2 matrix. -/
theorem trace_pow_add_two_of_det_eq_one
    (M : Matrix (Fin 2) (Fin 2) R) (h : M.det = 1) (k : ℕ) :
    (M ^ (k + 2)).trace = M.trace * (M ^ (k + 1)).trace - (M ^ k).trace := by
  rw [pow_add_two_of_det_eq_one M h k, Matrix.trace_sub, Matrix.trace_smul,
    smul_eq_mul]

/-- `tr (M⁰) = 2` in dimension two. -/
theorem trace_pow_zero_fin_two (M : Matrix (Fin 2) (Fin 2) R) :
    (M ^ 0).trace = 2 := by
  simp

/-! ### Part 2: the Temperley–Lieb / Hecke (2,1) representation -/

/-- First TL generator on the standard 2-dim module, loop value `δ`. -/
def tlE₁ (δ : R) : Matrix (Fin 2) (Fin 2) R := !![δ, 1; 0, 0]

/-- Second TL generator on the standard 2-dim module, loop value `δ`. -/
def tlE₂ (δ : R) : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, δ]

theorem tlE₁_sq (δ : R) : tlE₁ δ * tlE₁ δ = δ • tlE₁ δ := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [tlE₁, Matrix.mul_apply, Fin.sum_univ_two]

theorem tlE₂_sq (δ : R) : tlE₂ δ * tlE₂ δ = δ • tlE₂ δ := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [tlE₂, Matrix.mul_apply, Fin.sum_univ_two]

theorem tlE₁_E₂_E₁ (δ : R) : tlE₁ δ * tlE₂ δ * tlE₁ δ = tlE₁ δ := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [tlE₁, tlE₂, Matrix.mul_apply, Fin.sum_univ_two]

theorem tlE₂_E₁_E₂ (δ : R) : tlE₂ δ * tlE₁ δ * tlE₂ δ = tlE₂ δ := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [tlE₁, tlE₂, Matrix.mul_apply, Fin.sum_univ_two]

/-- Hecke generator `σᵢ = q − Eᵢ` (`δ = q + qi`). -/
def heckeSigma (q : R) (E : Matrix (Fin 2) (Fin 2) R) :
    Matrix (Fin 2) (Fin 2) R := q • 1 - E

/-- Candidate inverse `σᵢ⁻¹ = qi − Eᵢ`. -/
def heckeSigmaInv (qi : R) (E : Matrix (Fin 2) (Fin 2) R) :
    Matrix (Fin 2) (Fin 2) R := qi • 1 - E

/-- `σ₁ σ₁⁻¹ = 1` when `q * qi = 1`. -/
theorem heckeSigma₁_mul_inv (q qi : R) (hq : q * qi = 1) :
    heckeSigma q (tlE₁ (q + qi)) * heckeSigmaInv qi (tlE₁ (q + qi)) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [heckeSigma, heckeSigmaInv, tlE₁, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.one_apply] <;> linear_combination hq

/-- `σ₂ σ₂⁻¹ = 1` when `q * qi = 1`. -/
theorem heckeSigma₂_mul_inv (q qi : R) (hq : q * qi = 1) :
    heckeSigma q (tlE₂ (q + qi)) * heckeSigmaInv qi (tlE₂ (q + qi)) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [heckeSigma, heckeSigmaInv, tlE₂, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.one_apply] <;> linear_combination hq

/-- The photon vertex `V = σ₁ σ₂⁻¹` on the (2,1) module. -/
def photonVertex (q qi : R) : Matrix (Fin 2) (Fin 2) R :=
  heckeSigma q (tlE₁ (q + qi)) * heckeSigmaInv qi (tlE₂ (q + qi))

/-- Explicit entries: `V = !![1 − qi², q; −q, −q²]` (holds for any `q, qi`;
the unit condition enters only through `det` and `trace`). -/
theorem photonVertex_eq (q qi : R) :
    photonVertex q qi = !![1 - qi ^ 2, q; -q, -q ^ 2] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [photonVertex, heckeSigma, heckeSigmaInv, tlE₁, tlE₂,
      Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem photonVertex_det (q qi : R) (hq : q * qi = 1) :
    (photonVertex q qi).det = 1 := by
  rw [photonVertex_eq q qi, Matrix.det_fin_two_of]
  linear_combination (q * qi + 1) * hq

/-- `tr V = −(1 + x)` with `x = (q − qi)²`. -/
theorem photonVertex_trace (q qi : R) (hq : q * qi = 1) :
    (photonVertex q qi).trace = -(1 + (q - qi) ^ 2) := by
  rw [photonVertex_eq q qi, Matrix.trace_fin_two_of]
  linear_combination (-2 : R) * hq

/-- The photon-vertex cubic: `V³ = 1 + x • (V − V²)`, `x = (q − qi)²`. -/
theorem photonVertex_cubic (q qi : R) (hq : q * qi = 1) :
    photonVertex q qi ^ 3 =
      1 + (q - qi) ^ 2 • (photonVertex q qi - photonVertex q qi ^ 2) := by
  have h2 := sq_eq_trace_smul_sub_one_of_det_eq_one _ (photonVertex_det q qi hq)
  rw [photonVertex_trace q qi hq] at h2
  generalize photonVertex q qi = V at h2 ⊢
  generalize (q - qi) ^ 2 = x at h2 ⊢
  have h3 : V ^ 3 = V * V ^ 2 := by rw [pow_succ']
  rw [h3, h2, mul_sub, Matrix.mul_smul, mul_one, ← sq, h2]
  module

/-! ### Part 3: the Chebyshev trace sequence of the vertex -/

/-- `tr (V^(k+2)) = t · tr (V^(k+1)) − tr (V^k)` with `t = −(1 + x)`. -/
theorem photonVertex_trace_pow_add_two (q qi : R) (hq : q * qi = 1) (k : ℕ) :
    (photonVertex q qi ^ (k + 2)).trace =
      -(1 + (q - qi) ^ 2) * (photonVertex q qi ^ (k + 1)).trace -
        (photonVertex q qi ^ k).trace := by
  rw [trace_pow_add_two_of_det_eq_one _ (photonVertex_det q qi hq),
    photonVertex_trace q qi hq]

theorem photonVertex_trace_pow_zero (q qi : R) :
    (photonVertex q qi ^ 0).trace = 2 :=
  trace_pow_zero_fin_two _

/-- `tr (V³) = 2 − 3x² − x³` with `x = (q − qi)²`. -/
theorem photonVertex_trace_pow_three (q qi : R) (hq : q * qi = 1) :
    (photonVertex q qi ^ 3).trace =
      2 - 3 * ((q - qi) ^ 2) ^ 2 - ((q - qi) ^ 2) ^ 3 := by
  have h1 : (photonVertex q qi ^ 1).trace = -(1 + (q - qi) ^ 2) := by
    rw [pow_one, photonVertex_trace q qi hq]
  have h2 := photonVertex_trace_pow_add_two q qi hq 0
  rw [zero_add, h1, photonVertex_trace_pow_zero] at h2
  have h3 := photonVertex_trace_pow_add_two q qi hq 1
  rw [show 1 + 2 = 3 from rfl, show 1 + 1 = 2 from rfl, h2, h1] at h3
  rw [h3]
  ring

end QOU.Confinement
