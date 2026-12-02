import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases

/-!
# Algebraic Helicity Cofactor, Unimodular Pairing, and Squared Norm Bound (`[CommRing R]`)

Pure constructive algebraic & ordered-ring core (§7c / `qou-dk7p`) extracted from
`KhesinHelicityR3` and `DeTurckGluckHelicityBound`, with **zero** `noncomputable`, **zero** `Real`,
**zero** `MeasureTheory`, and **zero** `fderiv`:

1. **Computable `[CommRing R]` 3D cross-product / adjugate cofactor identities:**
   * `mulVec_cross_mulVec`: `(M *ᵥ u) ⨯₃ (M *ᵥ v) = M.adjugateᵀ *ᵥ (u ⨯₃ v)`
   * `dot_mulVec_cross_mulVec`: `c ⬝ᵥ ((M *ᵥ u) ⨯₃ (M *ᵥ v)) = (M.adjugate *ᵥ c) ⬝ᵥ (u ⨯₃ v)`
2. **Division-free `[CommRing R]` unimodular inverse-adjugate & covector-vector pairing:**
   * `det_eq_one_of_mul_eq_one`: `M * N = 1 ∧ M.det = 1 ⟹ N.det = 1`
   * `adjugate_eq_of_mul_eq_one_of_det_one`: `M * N = 1 ∧ M.det = 1 ⟹ N.adjugate = M` (proved
     purely via `N * N.adjugate = N.det • 1` without `Matrix.inv` or `Ring.inverse`!)
   * `mulVec_dot_transpose_mulVec_of_mul_eq_one`: `N * M = 1 ⟹ (M *ᵥ ξ) ⬝ᵥ (Nᵀ *ᵥ A) = ξ ⬝ᵥ A`
3. **Ordered-ring squared & absolute helicity bounds (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):**
   * `helicity_sq_le_of_norm_sq_bound` & `abs_helicity_le_of_norm_sq_bound` (`0` `Real.sqrt`,
     `0` `Real.rpow`).
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.KhesinHelicityAlgebraic

open Matrix

section CommRingCofactor

variable {R : Type*} [CommRing R]

/-- The 3D cofactor identity `(M u) × (M v) = adj(M)ᵀ (u × v)` over any `[CommRing R]`. -/
theorem mulVec_cross_mulVec (M : Matrix (Fin 3) (Fin 3) R) (u v : Fin 3 → R) :
    (M *ᵥ u) ⨯₃ (M *ᵥ v) = M.adjugateᵀ *ᵥ (u ⨯₃ v) := by
  ext i; fin_cases i <;>
    simp [cross_apply, mulVec, dotProduct, Fin.sum_univ_three, adjugate_fin_three] <;> ring

/-- Adjoint cross-product pairing `c ⬝ᵥ ((M u) × (M v)) = (adj(M) c) ⬝ᵥ (u × v)` over `[CommRing R]`. -/
theorem dot_mulVec_cross_mulVec (M : Matrix (Fin 3) (Fin 3) R) (c u v : Fin 3 → R) :
    c ⬝ᵥ ((M *ᵥ u) ⨯₃ (M *ᵥ v)) = (M.adjugate *ᵥ c) ⬝ᵥ (u ⨯₃ v) := by
  rw [mulVec_cross_mulVec, dotProduct_mulVec, vecMul_transpose]

/-- If `M * N = 1` and `det M = 1` over `[CommRing R]`, then `det N = 1`. -/
theorem det_eq_one_of_mul_eq_one {n : Type*} [Fintype n] [DecidableEq n]
    {M N : Matrix n n R} (hMN : M * N = 1) (hM : M.det = 1) : N.det = 1 := by
  have h := congrArg Matrix.det hMN
  rwa [Matrix.det_mul, Matrix.det_one, hM, one_mul] at h

/-- **Division-free unimodular inverse-adjugate theorem (`0` `Ring.inverse`):**
If `M * N = 1` and `det M = 1` over `[CommRing R]`, then `adj(N) = M`. -/
theorem adjugate_eq_of_mul_eq_one_of_det_one {n : Type*} [Fintype n] [DecidableEq n]
    {M N : Matrix n n R} (hMN : M * N = 1) (hM : M.det = 1) : N.adjugate = M := by
  have hN : N.det = 1 := det_eq_one_of_mul_eq_one hMN hM
  have hadj : N * N.adjugate = 1 := by rw [Matrix.mul_adjugate, hN, one_smul]
  calc N.adjugate = 1 * N.adjugate := (Matrix.one_mul _).symm
    _ = (M * N) * N.adjugate := by rw [hMN]
    _ = M * (N * N.adjugate) := Matrix.mul_assoc M N N.adjugate
    _ = M * 1 := by rw [hadj]
    _ = M := Matrix.mul_one M

/-- Algebraic helicity-density pairing invariance `(M ξ) ⬝ᵥ (Nᵀ A) = ξ ⬝ᵥ A` whenever `N * M = 1`. -/
theorem mulVec_dot_transpose_mulVec_of_mul_eq_one {n : Type*} [Fintype n] [DecidableEq n]
    {M N : Matrix n n R} (hNM : N * M = 1) (ξ A : n → R) :
    (M *ᵥ ξ) ⬝ᵥ (Nᵀ *ᵥ A) = ξ ⬝ᵥ A := by
  rw [dotProduct_comm, dotProduct_mulVec, mulVec_transpose, vecMul_vecMul, hNM, vecMul_one,
    dotProduct_comm]

end CommRingCofactor

section OrderedRingHelicityBound

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Root-free Cauchy–Schwarz helicity bound:** if `H² ≤ B2 · V2`, `B2 ≤ N² · V2`, and `0 ≤ V2`,
then `H² ≤ (N · V2)²` over any strict ordered commutative ring. -/
theorem helicity_sq_le_of_norm_sq_bound {H B2 V2 N : R}
    (hV : 0 ≤ V2) (hCS : H ^ 2 ≤ B2 * V2) (hBS : B2 ≤ N ^ 2 * V2) :
    H ^ 2 ≤ (N * V2) ^ 2 := by
  calc H ^ 2 ≤ B2 * V2 := hCS
    _ ≤ (N ^ 2 * V2) * V2 := mul_le_mul_of_nonneg_right hBS hV
    _ = (N * V2) ^ 2 := by ring

/-- **Root-free `|H| ≤ N · V2` bound** over any strict ordered commutative ring. -/
theorem abs_helicity_le_of_norm_sq_bound {H B2 V2 N : R}
    (hN : 0 ≤ N) (hV : 0 ≤ V2) (hCS : H ^ 2 ≤ B2 * V2) (hBS : B2 ≤ N ^ 2 * V2) :
    |H| ≤ N * V2 := by
  have hsq := helicity_sq_le_of_norm_sq_bound hV hCS hBS
  have hNV : 0 ≤ N * V2 := mul_nonneg hN hV
  nlinarith [sq_abs H, abs_nonneg H]

end OrderedRingHelicityBound

end QOU.FluidDynamics.KhesinHelicityAlgebraic
