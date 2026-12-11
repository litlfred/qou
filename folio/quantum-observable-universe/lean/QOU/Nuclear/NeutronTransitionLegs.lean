import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring

/-!
# Adjoint K-weights of the β transition on the doubled space (pass 12, scope a)

Pure algebra over a commutative ring with `q * qi = 1`. No measured value.

Convention D: `K = diag(q, qi)`, `Kᵢ = diag(qi, q)` its inverse. `F = E₂₁` (β⁻, lowering, under
the 2026-12-05 label ruling), `E = E₁₂` (β⁺). The doubled space is `W ⊗ W*`, acted on by
`K ⊗ Kᵢᵀ`. (The identity `K F K⁻¹ = q⁻² F` itself is owned by the "Map the open problems"
thread; it is re-proved here only as the 2×2 input `ad_F`.)

* `ad_F`, `ad_E`: `K F Kᵢ = qi² • F`, `K E Kᵢ = q² • E`.
* `ad_dual_F`: on the dual leg, `Kᵢᵀ Fᵀ Kᵀ = qi² • Fᵀ`. Adjoint weights survive the dual
  transpose (the failed pass-12 prediction K1).
* `ad_kron`: weights multiply on `W ⊗ W*`.
* `one_leg`: `F ⊗ 1` has weight `qi²`.
* `dual_both_legs`: `F ⊗ Fᵀ` has weight `qi⁴`.
* `hermitian_both_legs`: `F ⊗ E` (amplitude × Hermitian conjugate) has weight `1`.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 12
-/

namespace QOU.Nuclear.NeutronTransitionLegs

open Matrix
open scoped Kronecker

variable {R : Type*} [CommRing R]

/-- `K = diag(q, qi)`. -/
def K (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, qi]

/-- Lowering `F` (β⁻). -/
def F : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]

/-- Raising `E` (β⁺). -/
def E : Matrix (Fin 2) (Fin 2) R := !![0, 1; 0, 0]

theorem K_mul_K_inv (q qi : R) (h : q * qi = 1) : K q qi * K qi q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K, Matrix.mul_apply, Fin.sum_univ_two, h, mul_comm]

theorem ad_F (q qi : R) : K q qi * F * K qi q = qi ^ 2 • (F : Matrix (Fin 2) (Fin 2) R) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K, F, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem ad_E (q qi : R) : K q qi * E * K qi q = q ^ 2 • (E : Matrix (Fin 2) (Fin 2) R) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K, E, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem ad_dual_F (q qi : R) :
    (K qi q)ᵀ * (F : Matrix (Fin 2) (Fin 2) R)ᵀ * (K q qi)ᵀ = qi ^ 2 • (F : Matrix (Fin 2) (Fin 2) R)ᵀ := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K, F, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem ad_one (q qi : R) (h : q * qi = 1) :
    K q qi * (1 : Matrix (Fin 2) (Fin 2) R) * K qi q = 1 := by
  rw [Matrix.mul_one, K_mul_K_inv q qi h]

/-- Weights multiply on the tensor product (Kronecker form of `W ⊗ W*`). -/
theorem ad_kron (P Pi Q Qi A B : Matrix (Fin 2) (Fin 2) R) (a b : R)
    (hA : P * A * Pi = a • A) (hB : Q * B * Qi = b • B) :
    (P ⊗ₖ Q) * (A ⊗ₖ B) * (Pi ⊗ₖ Qi) = (a * b) • (A ⊗ₖ B) := by
  rw [← Matrix.mul_kronecker_mul, ← Matrix.mul_kronecker_mul, hA, hB,
    Matrix.smul_kronecker, Matrix.kronecker_smul, smul_smul]

theorem one_leg (q qi : R) (h : q * qi = 1) :
    (K q qi ⊗ₖ (K qi q)ᵀ) * (F ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) R)) * (K qi q ⊗ₖ (K q qi)ᵀ)
      = (qi ^ 2 * 1) • (F ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) R)) := by
  apply ad_kron
  · exact ad_F q qi
  · rw [Matrix.mul_one, ← Matrix.transpose_mul, K_mul_K_inv q qi h, Matrix.transpose_one, one_smul]

theorem dual_both_legs (q qi : R) :
    (K q qi ⊗ₖ (K qi q)ᵀ) * (F ⊗ₖ (F : Matrix (Fin 2) (Fin 2) R)ᵀ) * (K qi q ⊗ₖ (K q qi)ᵀ)
      = (qi ^ 2 * qi ^ 2) • (F ⊗ₖ (F : Matrix (Fin 2) (Fin 2) R)ᵀ) :=
  ad_kron _ _ _ _ _ _ _ _ (ad_F q qi) (ad_dual_F q qi)

theorem hermitian_both_legs (q qi : R) (h : q * qi = 1) :
    (K q qi ⊗ₖ K q qi) * (F ⊗ₖ (E : Matrix (Fin 2) (Fin 2) R)) * (K qi q ⊗ₖ K qi q)
      = (1 : R) • (F ⊗ₖ (E : Matrix (Fin 2) (Fin 2) R)) := by
  have hw : qi ^ 2 * q ^ 2 = 1 := by
    calc qi ^ 2 * q ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [h]; ring
  rw [← hw]
  exact ad_kron _ _ _ _ _ _ _ _ (ad_F q qi) (ad_E q qi)

end QOU.Nuclear.NeutronTransitionLegs
