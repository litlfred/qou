import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Inverse of a bordered matrix via the Schur complement

For a symmetric invertible `M : Matrix n n K` over a commutative ring, a border column `c`
and a corner `g`, the matrix `[[M, c], [cᵀ, g]]` (a `Matrix.fromBlocks` over
`n ⊕ Unit`) has two-sided inverse
`[[M⁻¹ + u uᵀ k⁻¹, -u k⁻¹], [-uᵀ k⁻¹, k⁻¹]]`
where `u = M⁻¹ c` and `k = g - cᵀ M⁻¹ c` is the Schur complement, assumed a unit.

Generic commutative ring `K` (the Schur complement is assumed a unit, and its inverse is `Ring.inverse`); no archimedean structure is used.  The proof is a direct block
computation (`Matrix.fromBlocks_multiply`), not an appeal to Mathlib's
Schur-complement API.
-/

namespace MathlibExt.Electrical.BorderedInverse

open Matrix

variable {n K : Type*} [Fintype n] [DecidableEq n] [CommRing K]

/-- Border column as an `n × Unit` matrix. -/
def colOf (c : n → K) : Matrix n Unit K := Matrix.of fun i _ => c i

/-- A scalar as a `Unit × Unit` matrix. -/
def scal (a : K) : Matrix Unit Unit K := Matrix.of fun _ _ => a

/-- The bordered matrix `[[M, c], [cᵀ, g]]`. -/
def bordered (M : Matrix n n K) (c : n → K) (g : K) : Matrix (n ⊕ Unit) (n ⊕ Unit) K :=
  Matrix.fromBlocks M (colOf c) (colOf c)ᵀ (scal g)

/-- The Schur complement `k = g - cᵀ M⁻¹ c`. -/
noncomputable def schur (M : Matrix n n K) (c : n → K) (g : K) : K := g - c ⬝ᵥ (M⁻¹ *ᵥ c)

/-- The stated inverse, with `u = M⁻¹ c`. -/
noncomputable def borderedInv (M : Matrix n n K) (c : n → K) (g : K) : Matrix (n ⊕ Unit) (n ⊕ Unit) K :=
  let u : Matrix n Unit K := M⁻¹ * colOf c
  let k := schur M c g
  Matrix.fromBlocks (M⁻¹ + Ring.inverse k • (u * uᵀ)) (-(Ring.inverse k) • u) (-(Ring.inverse k) • uᵀ) (scal (Ring.inverse k))

theorem bordered_mul_borderedInv (M : Matrix n n K) (c : n → K) (g : K)
    (hM : IsUnit M.det) (hsym : Mᵀ = M) (hk : IsUnit (schur M c g)) :
    bordered M c g * borderedInv M c g = 1 := by
  have hMM : M * M⁻¹ = 1 := Matrix.mul_nonsing_inv M hM
  have hsymi : (M⁻¹)ᵀ = M⁻¹ := by
    rw [Matrix.transpose_nonsing_inv, hsym]
  have hCt : (colOf c)ᵀ * M⁻¹ = (M⁻¹ * colOf c)ᵀ := by
    rw [Matrix.transpose_mul, hsymi]
  have hs : (colOf c)ᵀ * (M⁻¹ * colOf c) = scal (c ⬝ᵥ (M⁻¹ *ᵥ c)) := by
    ext i j
    simp [colOf, scal, Matrix.mul_apply, Matrix.mulVec, dotProduct, Matrix.transpose_apply]
  have hMu : M * (M⁻¹ * colOf c) = colOf c := by
    rw [← Matrix.mul_assoc, hMM, Matrix.one_mul]
  have hsc : ∀ (a : K) (X : Matrix n Unit K), X * scal a = a • X := by
    intro a X; ext i j; simp [scal, Matrix.mul_apply, mul_comm]
  have hsc' : ∀ (a : K) (X : Matrix Unit n K), scal a * X = a • X := by
    intro a X; ext i j; simp [scal, Matrix.mul_apply]
  have hss' : ∀ (a b : K), scal a * scal b = scal (a * b) := by
    intro a b; ext i j; simp [scal, Matrix.mul_apply]
  have hkdef : schur M c g = g - c ⬝ᵥ (M⁻¹ *ᵥ c) := rfl
  have hkinv : Ring.inverse (schur M c g) * schur M c g = 1 := Ring.inverse_mul_cancel _ hk
  unfold bordered borderedInv
  simp only
  rw [Matrix.fromBlocks_multiply, ← Matrix.fromBlocks_one]
  generalize hkk : schur M c g = k at *
  generalize hss : c ⬝ᵥ (M⁻¹ *ᵥ c) = s at *
  generalize hu : M⁻¹ * colOf c = u at *
  refine Matrix.fromBlocks_inj.2 ⟨?_, ?_, ?_, ?_⟩
  · simp only [Matrix.mul_add, Matrix.mul_smul,
      ← Matrix.mul_assoc, hMM, hMu]
    module
  · simp only [Matrix.mul_smul, hMu, hsc]
    module
  · simp only [Matrix.mul_add, Matrix.mul_smul, hCt, hsc', ← Matrix.mul_assoc, hs]
    have h : (1 : K) + Ring.inverse k * s - g * Ring.inverse k = 0 := by
      linear_combination (-1 : K) * hkinv + (Ring.inverse k) * hkdef
    calc _ = ((1 : K) + Ring.inverse k * s - g * Ring.inverse k) • uᵀ := by module
      _ = 0 := by rw [h, zero_smul]
  · rw [Matrix.mul_smul, hs, hss']
    ext i j
    cases i; cases j
    simp only [scal, Matrix.smul_apply, Matrix.of_apply, Matrix.add_apply, Matrix.one_apply_eq,
      smul_eq_mul]
    linear_combination hkinv - (Ring.inverse k) * hkdef

/-- Two-sided inverse: the stated matrix is also a left inverse. -/
theorem borderedInv_mul_bordered (M : Matrix n n K) (c : n → K) (g : K)
    (hM : IsUnit M.det) (hsym : Mᵀ = M) (hk : IsUnit (schur M c g)) :
    borderedInv M c g * bordered M c g = 1 :=
  mul_eq_one_comm.1 (bordered_mul_borderedInv M c g hM hsym hk)

/-- The bordered matrix is invertible with the stated inverse (`Matrix.inv` form). -/
theorem bordered_inv_eq (M : Matrix n n K) (c : n → K) (g : K)
    (hM : IsUnit M.det) (hsym : Mᵀ = M) (hk : IsUnit (schur M c g)) :
    (bordered M c g)⁻¹ = borderedInv M c g :=
  Matrix.inv_eq_right_inv (bordered_mul_borderedInv M c g hM hsym hk)

end MathlibExt.Electrical.BorderedInverse
