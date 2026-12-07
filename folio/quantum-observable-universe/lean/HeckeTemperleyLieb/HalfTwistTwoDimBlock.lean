import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# The half-twist `σ₀σ₁σ₀` on the two-dimensional block of `H₃(q)`

Literature: Snyder–Tingley, *The half-twist for `U_q(g)` representations*, Algebra Number Theory 3
(2009) 809–834 (arXiv 0810.0084), for the half-twist as the square root of the ribbon element;
the Hecke algebra relation `σ² = (q − q⁻¹)σ + 1` is the corpus convention (eigenvalues `q`, `−q⁻¹`).

Over a commutative ring `R` with `q` and `q² + 1` units, the two-dimensional (2,1) block of `H₃(q)`
is given by `σ₀ = diag(q, −q⁻¹)` and an explicit `σ₁`, with inverses taken through `Ring.inverse`
(base-ring strangler; over a field these are the quotients and the hypotheses are `q ≠ 0`,
`q² + 1 ≠ 0`). We prove, for all such `q` (no analysis, no ordering):

1. `σ₀` and `σ₁` satisfy the Hecke relation and the braid relation;
2. the half-twist `Δ = σ₀σ₁σ₀` has `Δ² = 1`, trace `0` and determinant `−1`.

The corollary is the recorded fact that the electron word has character `0` on this block for every
`q`. This is a derived identity in `H₃(q)`; no measured value enters.
-/

namespace QOU.HeckeTemperleyLieb.HalfTwist

open Matrix

variable {R : Type*} [CommRing R]

/-- `σ₀` on the two-dimensional block: eigenvalues `q` and `−q⁻¹`. -/
noncomputable def sigma0 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -Ring.inverse q]

/-- `σ₁` on the two-dimensional block, in the basis where `σ₀` is diagonal. -/
noncomputable def sigma1 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-Ring.inverse (q ^ 3 + q), 1;
     (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2), q ^ 3 * Ring.inverse (q ^ 2 + 1)]

/-- The half-twist `Δ = σ₀σ₁σ₀`. -/
noncomputable def halfTwist (q : R) : Matrix (Fin 2) (Fin 2) R := sigma0 q * sigma1 q * sigma0 q

/-- The unit relations used below: with `q` and `q² + 1` units, each inverse in `σ₀`, `σ₁` is
expressed through `q⁻¹` and `(q² + 1)⁻¹`. -/
theorem inverse_relations {q : R} (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    q * Ring.inverse q = 1 ∧ (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 ∧
    Ring.inverse (q ^ 3 + q) = Ring.inverse q * Ring.inverse (q ^ 2 + 1) ∧
    Ring.inverse ((q ^ 2 + 1) ^ 2) = Ring.inverse (q ^ 2 + 1) ^ 2 := by
  refine ⟨Ring.mul_inverse_cancel q hq, Ring.mul_inverse_cancel _ h1, ?_, ?_⟩
  · have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this, Ring.mul_inverse_rev, mul_comm]
  · rw [show (q ^ 2 + 1) ^ 2 = (q ^ 2 + 1) * (q ^ 2 + 1) by ring, Ring.mul_inverse_rev,
      sq (Ring.inverse (q ^ 2 + 1))]

theorem hecke_sigma0 (q : R) (hq : IsUnit q) :
    sigma0 q * sigma0 q = (q - Ring.inverse q) • sigma0 q + 1 := by
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma0, Matrix.mul_apply, Fin.sum_univ_two] <;> grind

theorem hecke_sigma1 (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    sigma1 q * sigma1 q = (q - Ring.inverse q) • sigma1 q + 1 := by
  obtain ⟨hqi, hwi, h3, h22⟩ := inverse_relations hq h1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma1, Matrix.mul_apply, Fin.sum_univ_two, h3, h22] <;> grind

theorem braid_relation (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    sigma0 q * sigma1 q * sigma0 q = sigma1 q * sigma0 q * sigma1 q := by
  obtain ⟨hqi, hwi, h3, h22⟩ := inverse_relations hq h1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sigma0, sigma1, Matrix.mul_apply, Fin.sum_univ_two, h3, h22] <;> grind

/-- The half-twist squares to the identity on the (2,1) block, for every admissible `q`. -/
theorem halfTwist_sq (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    halfTwist q * halfTwist q = 1 := by
  obtain ⟨hqi, hwi, h3, h22⟩ := inverse_relations hq h1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [halfTwist, sigma0, sigma1, Matrix.mul_apply, Fin.sum_univ_two, h3, h22] <;> grind

/-- The electron word has character `0` on the (2,1) block. -/
theorem halfTwist_trace (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    (halfTwist q).trace = 0 := by
  obtain ⟨hqi, hwi, h3, h22⟩ := inverse_relations hq h1
  simp [halfTwist, sigma0, sigma1, Matrix.trace, Fin.sum_univ_two, h3, h22]
  grind

theorem halfTwist_det (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    (halfTwist q).det = -1 := by
  obtain ⟨hqi, hwi, h3, h22⟩ := inverse_relations hq h1
  simp [halfTwist, sigma0, sigma1, Matrix.det_fin_two, h3, h22]
  grind

end QOU.HeckeTemperleyLieb.HalfTwist
