import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The pivot and the weak vertex do not commute

Accuracy-gap map, problem 3 (owner, 2026-12-07: "check didnt miss a non-comm factor").
Pure algebra over a commutative ring; no physical reading.

On the fundamental of `U_q(sl₂)` in Convention D, `K = diag(q, q⁻¹)` and the lowering vertex
`F = E₂₁` (the β⁻ vertex under the 2026-12-05 label ruling) satisfy `K F K⁻¹ = q⁻² F` (`pivot_conj_lower`). So a
transition through the vertex, read in the pivotal trace, carries `q⁻²` relative to the static
splitting of the two weights. The pivot on three strands, `K ⊗ K ⊗ K`, has trace `(q + q⁻¹)³ = [2]³`
(`pivot_trace_three`), where the classical trace of the identity is `2³`.

In the pivotal functional `X ↦ tr(K X)` this is a twisted-trace (KMS) property:
`tr(K F X) = q⁻² tr(K X F)` (`lower_kms`, from the general `pivotal_twist`). The vertex placed
before the state and after it differ by `q⁻²`; the `β⁺` vertex `E` carries `q²`.

Reading (not formalised): with the static splitting `2E₀ ln q`, these two give the comparison
`q⁻² ([2]/2)³ · 2E₀ ln q` for `Q_β`. That comparison uses a measured scale and is not a proof.
-/

namespace QOU.Nuclear.PivotVertex

open Matrix
open scoped Kronecker

variable {R : Type*} [CommRing R]

/-- The pivot `K = diag(q, q⁻¹)`, with `qi` standing for `q⁻¹`. -/
def K (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, qi]

/-- The lowering vertex `F = E₂₁`. -/
def F : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]

theorem K_mul_K_inv (q qi : R) (h : q * qi = 1) : K q qi * K qi q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K, Matrix.mul_apply, Fin.sum_univ_two]
  · exact h
  · rw [mul_comm]; exact h

/-- **`K F K⁻¹ = q⁻² F`.** -/
theorem pivot_conj_lower (q qi : R) : K q qi * F * K qi q = (qi * qi) • (F : Matrix (Fin 2) (Fin 2) R) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K, F, Matrix.mul_apply, Fin.sum_univ_two]

/-- The raising vertex picks up `q²`: `K E K⁻¹ = q² E`. -/
theorem pivot_conj_raise (q qi : R) :
    K q qi * (!![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) R) * K qi q = (q * q) • !![0, 1; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K, Matrix.mul_apply, Fin.sum_univ_two]

/-- **β⁺ is the bar image of β⁻.** Under `q ↔ q⁻¹` the lowering relation becomes
`K F K⁻¹ = q² F`, the same coefficient the raising vertex carries. -/
theorem bar_lower_eq_raise_coeff (q qi : R) :
    K qi q * F * K q qi = (q * q) • (F : Matrix (Fin 2) (Fin 2) R) :=
  pivot_conj_lower qi q

theorem pivot_trace (q qi : R) : (K q qi).trace = q + qi := by
  simp [K, Matrix.trace, Fin.sum_univ_two]

/-- **The pivot on three strands has trace `[2]³`.** -/
theorem pivot_trace_three (q qi : R) :
    (K q qi ⊗ₖ K q qi ⊗ₖ K q qi).trace = (q + qi) ^ 3 := by
  rw [Matrix.trace_kronecker, Matrix.trace_kronecker, pivot_trace]; ring

/-- The classical count: the identity on three strands has trace `2³`. -/
theorem identity_trace_three :
    ((1 : Matrix (Fin 2) (Fin 2) R) ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) R) ⊗ₖ
      (1 : Matrix (Fin 2) (Fin 2) R)).trace = 2 ^ 3 := by
  rw [Matrix.trace_kronecker, Matrix.trace_kronecker, Matrix.trace_one]; simp; norm_num

/-- **Twisted-trace (KMS) form.** If `K A = c • (A K)`, the pivotal functional `X ↦ tr(K X)`
satisfies `tr(K (A X)) = c * tr(K (X A))`, for square matrices of any size. -/
theorem pivotal_twist {n : Type*} [Fintype n] [DecidableEq n]
    (Kp A X : Matrix n n R) (c : R) (hc : Kp * A = c • (A * Kp)) :
    (Kp * (A * X)).trace = c * (Kp * (X * A)).trace := by
  rw [← Matrix.mul_assoc, hc, Matrix.smul_mul, Matrix.trace_smul, smul_eq_mul,
    Matrix.mul_assoc, Matrix.trace_mul_comm A, Matrix.mul_assoc]

/-- `K F = q⁻² F K` (given `q q⁻¹ = 1`). -/
theorem pivot_mul_lower (q qi : R) (h : q * qi = 1) :
    K q qi * F = (qi * qi) • (F * K q qi) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K, F, Matrix.mul_apply, Fin.sum_univ_two]
  linear_combination (-qi) * h

/-- **The β⁻ vertex in the pivotal trace: `tr(K F X) = q⁻² tr(K X F)`.** The vertex placed
before the state and after it differ by `q⁻²`; this is the KMS (detailed-balance) twist of the
pivot, not a free normalisation. -/
theorem lower_kms (q qi : R) (h : q * qi = 1) (X : Matrix (Fin 2) (Fin 2) R) :
    (K q qi * (F * X)).trace = (qi * qi) * (K q qi * (X * F)).trace :=
  pivotal_twist _ _ _ _ (pivot_mul_lower q qi h)

end QOU.Nuclear.PivotVertex
