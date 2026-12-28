/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FiveTwoStokesSource

/-!
# The Stokes matrix `S⁺` of `5₂` as a connection matrix

Let `A` be the matrix with rows `(y⁰_μ, y¹_μ, y²_μ)`, `μ = 0, 1, 2`. The `q`-difference equation of these series has
order three, so every other row of solutions is a combination of the rows of `A`. The theorem gives the combinations
for the rows of `Rᵀ A N`, where `R` is the right factor in the definition of `S⁺` and
`N = [[1,0,0],[0,-1,1],[0,0,1]]`. In the basis `H⁺₀, H⁺₁, H⁺₂` the matrix `N` is the sign change `diag(1,-1,1)`. The
coefficients are the columns of `T S⁺` with `T = [[0,0,-1],[-3,1,0],[1,0,0]]`: for the first column

  `-S⁺₃₁`,  `S⁺₂₁ - 3 S⁺₁₁`,  `S⁺₁₁`.

This is the algebraic half of the statement that `S⁺` connects the state integral of `5₂` with the state integral of
its mirror image. The analytic half is in `QOU.Transcendental.QCalculus.FiveTwoConnection`.

`stokesMinus_connection` is the same statement for `S⁻` and the series `z`, with other matrices of integers.
-/

namespace QCalculus.FiveTwoStokesQSeries

open PowerSeries Finset QDifferenceDuality ArrayThree Mat3

variable (R : Type*) [CommRing R]

/-- The rows of coefficients in terms of the entries of `S⁺`. -/
noncomputable def rowMatrix : Mat3 R⟦X⟧ := ⟨0, 0, -1, -3, 1, 0, 1, 0, 0⟩

/-- The sign change of the middle column, in the integral basis. -/
noncomputable def signMatrix : Mat3 R⟦X⟧ := ⟨1, 0, 0, 0, -1, 1, 0, 0, 1⟩

/-- **`(T S⁺)ᵀ A = Rᵀ A N`**, over any commutative ring and to all orders in `q`. -/
theorem stokesPlus_connection : mul (tr (mul (rowMatrix R) (stokesPlus R))) (A R 0) =
    mul (mul (tr (rightPlus R)) (A R 0)) (signMatrix R) := by
  have h1 : mul (tr (flip R)) (mul (tr (leftPlus R)) (tr (rowMatrix R))) = tr (con R 0) := by
    apply Mat3.ext <;> simp only [mul, tr, flip, leftPlus, rowMatrix, con, pow_zero] <;> ring1
  have h2 : mul (tr (stokesForm R)) (tr (gram R)) = signMatrix R := by
    apply Mat3.ext <;> simp only [mul, tr, stokesForm, gram, signMatrix] <;> ring1
  have e : tr (mul (rowMatrix R) (stokesPlus R)) = mul (tr (rightPlus R)) (mul (A R 0) (mul (tr (stokesForm R))
      (mul (tr (B R 0)) (mul (tr (flip R)) (mul (tr (leftPlus R)) (tr (rowMatrix R))))))) := by
    simp only [stokesPlus, tr_mul, tr_tr, ArrayThree.Mat3.mul_assoc]
  rw [e, h1]
  simp only [ArrayThree.Mat3.mul_assoc]
  rw [tr_B_con_A, h2]

/-- The rows of coefficients in terms of the entries of `S⁻`. -/
noncomputable def rowsMinus : Mat3 R⟦X⟧ := ⟨0, -1, 0, -1, -1, 0, 0, 0, 1⟩

/-- The sign change of the middle column, in the integral basis of the series `z`. -/
noncomputable def signMinus : Mat3 R⟦X⟧ := ⟨1, 1, 0, 0, -1, 0, 0, 0, 1⟩

/-- **`(T S⁻)ᵀ B = (F R)ᵀ B N`**, over any commutative ring and to all orders in `q`. Here `R` is the right factor of
`S⁻` and `F` is the row reversal. -/
theorem stokesMinus_connection : mul (tr (mul (rowsMinus R) (stokesMinus R))) (B R 0) =
    mul (mul (tr (mul (flip R) (rightMinus R))) (B R 0)) (signMinus R) := by
  have h1 : mul (tr (leftMinus R)) (tr (rowsMinus R)) = con R 0 := by
    apply Mat3.ext <;> simp only [mul, tr, leftMinus, rowsMinus, con, pow_zero] <;> ring1
  have h2 : mul (tr (stokesForm R)) (gram R) = signMinus R := by
    apply Mat3.ext <;> simp only [mul, tr, stokesForm, gram, signMinus] <;> ring1
  have e : tr (mul (rowsMinus R) (stokesMinus R)) = mul (tr (mul (flip R) (rightMinus R))) (mul (B R 0)
      (mul (tr (stokesForm R)) (mul (tr (A R 0)) (mul (tr (leftMinus R)) (tr (rowsMinus R)))))) := by
    simp only [stokesMinus, tr_mul, tr_tr, ArrayThree.Mat3.mul_assoc]
  rw [e, h1]
  simp only [ArrayThree.Mat3.mul_assoc]
  rw [tr_A_con_B, h2]

end QCalculus.FiveTwoStokesQSeries
