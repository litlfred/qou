import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

set_option autoImplicit false

/-!
# SM-36 rows 28-29: the `(2,1)`-hook representation of the Hecke algebra `H_3(q)`

Generic `[CommRing R]` with `q * qInv = 1` (no division, no ordering, no `ℝ`).
The two Hecke generators act on the 2-dimensional `(2,1)` representation as
explicit `2 × 2` matrices in a denominator-free (unnormalised, triangular)
basis.  Proved: Hecke quadratic relation `(σ - q)(σ + qInv) = 0`, braid relation,
vanishing of the cleared symmetrizer and antisymmetrizer, the cleared hook
central idempotent, and the primitive idempotent of `σ₁`.

NOT covered: the rows' field content (second Higgs doublet kinetic/mass terms,
portal couplings) and the identification of the rep with the Wedderburn block
inside an abstract `H_3(q)` (only the matrix representation is built; no
abstract algebra, no faithfulness statement).
-/

namespace QOU.StandardModel.SmRowsHookIdempotent

variable {R : Type*} [CommRing R]

/-- Generator `σ₁` on the `(2,1)` representation (cleared triangular basis). -/
def sigma1 (q qInv : R) : Matrix (Fin 2) (Fin 2) R :=
  !![q, 1; 0, -qInv]

/-- Generator `σ₂` on the `(2,1)` representation (cleared triangular basis). -/
def sigma2 (q qInv : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-qInv, 0; 1, q]

/-- Hecke quadratic relation for `σ₁`. -/
theorem sigma1_hecke (q qInv : R) :
    (sigma1 q qInv - q • (1 : Matrix (Fin 2) (Fin 2) R)) *
      (sigma1 q qInv + qInv • (1 : Matrix (Fin 2) (Fin 2) R)) = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sigma1, Matrix.mul_apply, Fin.sum_univ_two]

/-- Hecke quadratic relation for `σ₂`. -/
theorem sigma2_hecke (q qInv : R) :
    (sigma2 q qInv - q • (1 : Matrix (Fin 2) (Fin 2) R)) *
      (sigma2 q qInv + qInv • (1 : Matrix (Fin 2) (Fin 2) R)) = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sigma2, Matrix.mul_apply, Fin.sum_univ_two]

/-- Braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂`. -/
theorem braid (q qInv : R) (h : q * qInv = 1) :
    sigma1 q qInv * sigma2 q qInv * sigma1 q qInv =
      sigma2 q qInv * sigma1 q qInv * sigma2 q qInv := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sigma1, sigma2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | linear_combination (-(q + qInv)) * h | linear_combination (-1 : R) * h | linear_combination h | linear_combination (q + qInv) * h)

/-- `q`-symmetrizer `Σ_w q^{ℓ(w)} σ_w` of `S₃` (so `σᵢ x = q x`): projects on the trivial rep. -/
def symmetrizer (q qInv : R) : Matrix (Fin 2) (Fin 2) R :=
  1 + q • (sigma1 q qInv + sigma2 q qInv)
    + q ^ 2 • (sigma1 q qInv * sigma2 q qInv + sigma2 q qInv * sigma1 q qInv)
    + q ^ 3 • (sigma1 q qInv * sigma2 q qInv * sigma1 q qInv)

/-- `q`-antisymmetrizer `Σ_w (-qInv)^{ℓ(w)} σ_w` (so `σᵢ x = -qInv x`): projects on the sign rep. -/
def antisymmetrizer (q qInv : R) : Matrix (Fin 2) (Fin 2) R :=
  1 - qInv • (sigma1 q qInv + sigma2 q qInv)
    + qInv ^ 2 • (sigma1 q qInv * sigma2 q qInv + sigma2 q qInv * sigma1 q qInv)
    - qInv ^ 3 • (sigma1 q qInv * sigma2 q qInv * sigma1 q qInv)

/-- The cleared symmetrizer annihilates the `(2,1)` representation (no trivial component). -/
theorem symmetrizer_eq_zero (q qInv : R) (h : q * qInv = 1) :
    symmetrizer q qInv = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [symmetrizer, sigma1, sigma2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | linear_combination (-q^4 - 2*q^2 - 1) * h | linear_combination (-2*q^3 - q) * h | linear_combination (-q^3 - q) * h | linear_combination (q^3*qInv - 2*q^2 - 1) * h)

/-- The cleared antisymmetrizer annihilates the `(2,1)` representation (no sign component). -/
theorem antisymmetrizer_eq_zero (q qInv : R) (h : q * qInv = 1) :
    antisymmetrizer q qInv = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [antisymmetrizer, sigma1, sigma2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    (first | linear_combination (q*qInv^3 - 2*qInv^2 - 1) * h | linear_combination (2*qInv^3 + qInv) * h | linear_combination (qInv^3 + qInv) * h | linear_combination (-qInv^4 - 2*qInv^2 - 1) * h)

/-- Cleared hook central idempotent `c·1 - S - A` (with `c` the clearing scalar):
`c⁻¹` times it is `1 - S/c - A/c`, the complement of the trivial and sign blocks. -/
def hookCleared (c q qInv : R) : Matrix (Fin 2) (Fin 2) R :=
  c • (1 : Matrix (Fin 2) (Fin 2) R) - symmetrizer q qInv - antisymmetrizer q qInv

/-- On the `(2,1)` rep the cleared hook element is `c • 1` (trivial and sign blocks vanish). -/
theorem hookCleared_eq_smul_one (c q qInv : R) (h : q * qInv = 1) :
    hookCleared c q qInv = c • (1 : Matrix (Fin 2) (Fin 2) R) := by
  unfold hookCleared
  rw [symmetrizer_eq_zero q qInv h, antisymmetrizer_eq_zero q qInv h]
  simp

/-- Cleared idempotence: `e * e = c • e` for the cleared hook element. -/
theorem hookCleared_idempotent (c q qInv : R) (h : q * qInv = 1) :
    hookCleared c q qInv * hookCleared c q qInv = c • hookCleared c q qInv := by
  rw [hookCleared_eq_smul_one c q qInv h]
  simp [smul_smul]

/-- Primitive (rank-one) idempotent of `σ₁`, cleared: `σ₁ + qInv`. -/
def primE1 (q qInv : R) : Matrix (Fin 2) (Fin 2) R := sigma1 q qInv + qInv • 1

/-- Primitive idempotent of `σ₂`, cleared. -/
def primE2 (q qInv : R) : Matrix (Fin 2) (Fin 2) R := sigma2 q qInv + qInv • 1

theorem primE1_idempotent (q qInv : R) :
    primE1 q qInv * primE1 q qInv = (q + qInv) • primE1 q qInv := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [primE1, sigma1, Matrix.mul_apply, Fin.sum_univ_two]

theorem primE2_idempotent (q qInv : R) :
    primE2 q qInv * primE2 q qInv = (q + qInv) • primE2 q qInv := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [primE2, sigma2, Matrix.mul_apply, Fin.sum_univ_two]

/-- Temperley-Lieb relation `E₁E₂E₁ = E₁` (the rep factors through `TL₃`). -/
theorem primE_tl (q qInv : R) (h : q * qInv = 1) :
    primE1 q qInv * primE2 q qInv * primE1 q qInv = primE1 q qInv := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [primE1, primE2, sigma1, sigma2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    done

end QOU.StandardModel.SmRowsHookIdempotent
