import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring

/-!
# The pivot and the weak vertex do not commute

Accuracy-gap map, problem 3 (owner, 2026-12-07: "check didnt miss a non-comm factor").
Pure algebra over a commutative ring; no physical reading.

On the fundamental of `U_q(sl₂)` in Convention D, `K = diag(q, q⁻¹)` and the lowering vertex
`F = E₂₁` (the β⁻ vertex under the 2026-12-05 label ruling) satisfy `K F K⁻¹ = q⁻² F` (`pivot_conj_lower`). So a
transition through the vertex, read in the pivotal trace, carries `q⁻²` relative to the static
splitting of the two weights. The pivot on three strands, `K ⊗ K ⊗ K`, has trace `(q + q⁻¹)³ = [2]³`
(`pivot_trace_three`), where the classical trace of the identity is `2³`.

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

end QOU.Nuclear.PivotVertex
