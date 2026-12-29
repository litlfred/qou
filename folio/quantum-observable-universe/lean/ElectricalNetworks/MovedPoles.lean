import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.ColumnRowPartitioned
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# Moved poles, and the gluing law for response matrices

Assertions (pure linear algebra over a commutative ring; no physical claim):

1. **A fixed pole** (`fixedPole`). If `L v = λ v` and `b · v = 0`, then the rank-one
   perturbation `L + δ b bᵀ` still has `v` as an eigenvector with the same eigenvalue `λ`.
2. **`K₄`, one edge raised.** Let `Lp = k4Lap a b c + δ b₀ b₀ᵀ` with `b₀ = (1,-1,0,0)` (edge `01`
   only). Then `(1,1,-1,-1)` stays an eigenvector with eigenvalue `2(b+c)` (`k4Move_e1`), and
   `det (Lp - t·1) = (-t)(2(b+c) - t)((2a+b+c+δ-t)² - ((b-c)² + δ²))` as a polynomial identity over a
   commutative ring (`k4Move_charDet`).
3. **Glue law, Schur form on the Sum-indexed matrix.** For `A₁ A₂ : m × m`, `B₁ : m × p₁`,
   `B₂ : m × p₂`, `D₁`, `D₂` square with unit determinants, the glued matrix
   `G = fromBlocks (A₁+A₂) (fromCols B₁ B₂) (fromRows B₁ᵀ B₂ᵀ) (fromBlocks D₁ 0 0 D₂)` on
   `m ⊕ (p₁ ⊕ p₂)` satisfies
   `det G = det D₁ * det D₂ * det ((A₁ - B₁ D₁⁻¹ B₁ᵀ) + (A₂ - B₂ D₂⁻¹ B₂ᵀ))`
   (`glue_det`): response matrices add. The ingredient `B D⁻¹ Bᵀ = B₁ D₁⁻¹ B₁ᵀ + B₂ D₂⁻¹ B₂ᵀ`
   is `glue_quadform`.
-/

namespace MathlibExt.Electrical.MovedPoles

open Matrix

/-- Copy of `MathlibExt.Electrical.WeightedK4.k4Lap` (identical entries), restated so that this
file imports Mathlib only. -/
def k4Lap {R : Type*} [CommRing R] (a b c : R) : Matrix (Fin 4) (Fin 4) R :=
  !![a + b + c, -a, -b, -c;
     -a, a + b + c, -c, -b;
     -b, -c, a + b + c, -a;
     -c, -b, -a, a + b + c]

section Fixed

variable {n : Type*} [Fintype n] {R : Type*} [CommRing R]

/-- **Fixed pole.** -/
theorem fixedPole (L : Matrix n n R) (v b : n → R) (lam δ : R)
    (hv : L *ᵥ v = lam • v) (hb : b ⬝ᵥ v = 0) :
    (L + δ • vecMulVec b b) *ᵥ v = lam • v := by
  rw [Matrix.add_mulVec, hv, Matrix.smul_mulVec, Matrix.vecMulVec_mulVec, hb]
  simp

end Fixed

section K4

variable {R : Type*} [CommRing R]

/-- The edge vector of edge `01`. -/
def b0 : Fin 4 → R := ![1, -1, 0, 0]

/-- `K₄` with edge `01` raised by `δ`. -/
def k4Move (a b c δ : R) : Matrix (Fin 4) (Fin 4) R :=
  k4Lap a b c + δ • vecMulVec b0 b0

theorem k4Lap_e1 (a b c : R) :
    k4Lap a b c *ᵥ ![1, 1, -1, -1] = (2 * (b + c)) • ![1, 1, -1, -1] := by
  ext i
  fin_cases i <;> simp [k4Lap, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring

/-- (i) The pole `2(b+c)` is fixed by the move. -/
theorem k4Move_e1 (a b c δ : R) :
    k4Move a b c δ *ᵥ ![1, 1, -1, -1] = (2 * (b + c)) • ![1, 1, -1, -1] := by
  apply fixedPole _ _ _ _ _ (k4Lap_e1 a b c)
  simp [b0, dotProduct, Fin.sum_univ_four]

/-- The rank-one matrix of the edge vector `b₀` written out. -/
theorem vecMulVec_b0 :
    vecMulVec (b0 : Fin 4 → R) b0 = !![1, -1, 0, 0; -1, 1, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [b0, vecMulVec]

/-- Cofactor expansion of a `4 × 4` determinant along row `0`. -/
theorem det_four (a b c d e f g h i j k l m n o p : R) :
    (!![a, b, c, d; e, f, g, h; i, j, k, l; m, n, o, p]).det =
      a * (f * (k * p - l * o) - g * (j * p - l * n) + h * (j * o - k * n))
      - b * (e * (k * p - l * o) - g * (i * p - l * m) + h * (i * o - k * m))
      + c * (e * (j * p - l * n) - f * (i * p - l * m) + h * (i * n - j * m))
      - d * (e * (j * o - k * n) - f * (i * o - k * m) + g * (i * n - j * m)) := by
  rw [Matrix.det_succ_row_zero]
  simp [Fin.sum_univ_succ, Matrix.det_fin_three, Fin.succAbove]
  ring

/-- (ii) The characteristic determinant after the move. -/
theorem k4Move_charDet (a b c δ t : R) :
    (k4Move a b c δ - t • (1 : Matrix (Fin 4) (Fin 4) R)).det =
      (-t) * (2 * (b + c) - t) * ((2 * a + b + c + δ - t) ^ 2 - ((b - c) ^ 2 + δ ^ 2)) := by
  have hM : k4Move a b c δ - t • (1 : Matrix (Fin 4) (Fin 4) R) =
      !![a + b + c + δ - t, -a - δ, -b, -c;
         -a - δ, a + b + c + δ - t, -c, -b;
         -b, -c, a + b + c - t, -a;
         -c, -b, -a, a + b + c - t] := by
    unfold k4Move
    rw [vecMulVec_b0]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [k4Lap] <;> ring
  rw [hM, det_four]
  ring

end K4

section Glue

variable {m p₁ p₂ : Type*} [Fintype m] [DecidableEq m] [Fintype p₁] [DecidableEq p₁]
  [Fintype p₂] [DecidableEq p₂] {R : Type*} [CommRing R]

/-- Quadratic form of the block-diagonal interior splits over the two interiors. -/
theorem glue_quadform (B₁ : Matrix m p₁ R) (B₂ : Matrix m p₂ R) (D₁ : Matrix p₁ p₁ R)
    (D₂ : Matrix p₂ p₂ R) (h₁ : IsUnit D₁.det) (h₂ : IsUnit D₂.det) :
    fromCols B₁ B₂ * (fromBlocks D₁ 0 0 D₂)⁻¹ * (fromCols B₁ B₂)ᵀ =
      B₁ * D₁⁻¹ * B₁ᵀ + B₂ * D₂⁻¹ * B₂ᵀ := by
  have u₁ : IsUnit D₁ := (Matrix.isUnit_iff_isUnit_det _).mpr h₁
  have u₂ : IsUnit D₂ := (Matrix.isUnit_iff_isUnit_det _).mpr h₂
  rw [inv_fromBlocks_zero₁₂_of_isUnit_iff _ _ _ ⟨fun _ => u₂, fun _ => u₁⟩]
  simp only [Matrix.mul_zero, Matrix.zero_mul, neg_zero]
  rw [transpose_fromCols, fromCols_mul_fromBlocks, fromCols_mul_fromRows]
  simp [Matrix.mul_assoc]

/-- **Glue law (Schur form, Sum-indexed).** Response matrices add. -/
theorem glue_det (A₁ A₂ : Matrix m m R) (B₁ : Matrix m p₁ R) (B₂ : Matrix m p₂ R)
    (D₁ : Matrix p₁ p₁ R) (D₂ : Matrix p₂ p₂ R) (h₁ : IsUnit D₁.det) (h₂ : IsUnit D₂.det) :
    (fromBlocks (A₁ + A₂) (fromCols B₁ B₂) (fromRows B₁ᵀ B₂ᵀ) (fromBlocks D₁ 0 0 D₂)).det =
      D₁.det * D₂.det *
        ((A₁ - B₁ * D₁⁻¹ * B₁ᵀ) + (A₂ - B₂ * D₂⁻¹ * B₂ᵀ)).det := by
  have hD : IsUnit (fromBlocks D₁ 0 0 D₂).det := by
    rw [det_fromBlocks_zero₂₁]; exact h₁.mul h₂
  haveI : Invertible (fromBlocks D₁ 0 0 D₂) := Matrix.invertibleOfIsUnitDet _ hD
  rw [det_fromBlocks₂₂, Matrix.invOf_eq_nonsing_inv, det_fromBlocks_zero₂₁]
  have hT : fromRows B₁ᵀ B₂ᵀ = (fromCols B₁ B₂)ᵀ := by rw [transpose_fromCols]
  rw [hT, glue_quadform B₁ B₂ D₁ D₂ h₁ h₂]
  have : A₁ + A₂ - (B₁ * D₁⁻¹ * B₁ᵀ + B₂ * D₂⁻¹ * B₂ᵀ) =
      (A₁ - B₁ * D₁⁻¹ * B₁ᵀ) + (A₂ - B₂ * D₂⁻¹ * B₂ᵀ) := by abel
  rw [this]

end Glue

end MathlibExt.Electrical.MovedPoles

#print axioms MathlibExt.Electrical.MovedPoles.fixedPole
#print axioms MathlibExt.Electrical.MovedPoles.k4Move_e1
#print axioms MathlibExt.Electrical.MovedPoles.k4Move_charDet
#print axioms MathlibExt.Electrical.MovedPoles.glue_quadform
#print axioms MathlibExt.Electrical.MovedPoles.glue_det
