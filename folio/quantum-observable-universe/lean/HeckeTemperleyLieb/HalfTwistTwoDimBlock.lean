import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# The half-twist `σ₀σ₁σ₀` on the two-dimensional block of `H₃(q)`

Literature: Snyder–Tingley, *The half-twist for `U_q(g)` representations*, Algebra Number Theory 3
(2009) 809–834 (arXiv 0810.0084), for the half-twist as the square root of the ribbon element;
the Hecke algebra relation `σ² = (q − q⁻¹)σ + 1` is the corpus convention (eigenvalues `q`, `−q⁻¹`).

Over a field `R` with `q ≠ 0` and `q² + 1 ≠ 0`, the two-dimensional (2,1) block of `H₃(q)` is given
by `σ₀ = diag(q, −q⁻¹)` and an explicit `σ₁`. We prove, for all such `q` (no analysis, no ordering):

1. `σ₀` and `σ₁` satisfy the Hecke relation and the braid relation;
2. the half-twist `Δ = σ₀σ₁σ₀` has `Δ² = 1`, trace `0` and determinant `−1`.

The corollary is the recorded fact that the electron word has character `0` on this block for every
`q`. This is a derived identity in `H₃(q)`; no measured value enters.
-/

namespace QOU.HeckeTemperleyLieb.HalfTwist

open Matrix

variable {R : Type*} [Field R]

/-- `σ₀` on the two-dimensional block: eigenvalues `q` and `−q⁻¹`. -/
def sigma0 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -q⁻¹]

/-- `σ₁` on the two-dimensional block, in the basis where `σ₀` is diagonal. -/
def sigma1 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-(q ^ 3 + q)⁻¹, 1; (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2, q ^ 3 / (q ^ 2 + 1)]

/-- The half-twist `Δ = σ₀σ₁σ₀`. -/
def halfTwist (q : R) : Matrix (Fin 2) (Fin 2) R := sigma0 q * sigma1 q * sigma0 q

theorem hecke_sigma0 (q : R) (hq : q ≠ 0) :
    sigma0 q * sigma0 q = (q - q⁻¹) • sigma0 q + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma0, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem hecke_sigma1 (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    sigma1 q * sigma1 q = (q - q⁻¹) • sigma1 q + 1 := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq h1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem braid_relation (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    sigma0 q * sigma1 q * sigma0 q = sigma1 q * sigma0 q * sigma1 q := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq h1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma0, sigma1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- The half-twist squares to the identity on the (2,1) block, for every admissible `q`. -/
theorem halfTwist_sq (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    halfTwist q * halfTwist q = 1 := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq h1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [halfTwist, sigma0, sigma1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- The electron word has character `0` on the (2,1) block. -/
theorem halfTwist_trace (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (halfTwist q).trace = 0 := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq h1
  simp [halfTwist, sigma0, sigma1, Matrix.trace]
  field_simp; ring

theorem halfTwist_det (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (halfTwist q).det = -1 := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq h1
  simp [halfTwist, sigma0, sigma1, Matrix.det_fin_two]
  field_simp; ring

end QOU.HeckeTemperleyLieb.HalfTwist
