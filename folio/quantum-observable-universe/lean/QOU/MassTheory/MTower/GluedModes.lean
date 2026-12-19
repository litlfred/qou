import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Data.Matrix.Block

/-!
# F15c: one slot per mode on Kron-glued nucleon networks — exact identities

Bean `qou-mx0b`, front F15c. Pre-registration
`computations/probes/mtower/mx0b/f15c_preregistration.md`.

`A` copies of a nucleon network `M` (any square matrix over a commutative ring), pairwise glued on the
complete contact graph `K_A` by the same coupler `C` at the same sites. The glued operator is
`I ⊗ M + Lap(K_A) ⊗ C = I ⊗ (M + A C) − J ⊗ C`. At one slot level `ε` the matrix
`1 + ε L_A` is `blockDiag X − J ⊗ Y` with `X = 1 + ε(M + A C)` and `Y = ε C`.

* `det_blockDiag_sub_J`: `det(blockDiag X − J ⊗ Y) = (det X)^{A−1} · det(X − A Y)` whenever
  `det X` is a unit (a block Sylvester identity: `J ⊗ Y` factors through `ι`). With
  `X − A Y = 1 + εM` this is `det(1 + εL_A) = det(1 + εM) · det(1 + ε(M + A C))^{A−1}`
  (`det_glued_level`): the glued spectrum is `M` once and `M + A C` with multiplicity `A − 1`.
* `det_rank_one`: for a single-site coupler `C = c eₖeₖᵀ`,
  `det(Z + t eₖ eₖᵀ) = det Z · (1 + t (Z⁻¹)ₖₖ)` (matrix determinant lemma).

So per level the same-site binding is `(A − 1) ln(1 + A c w)` with `w = ε((1+εM)⁻¹)ₖₖ`, the form
already bounded in `ContactSpectralFunctional.lean` (`B(K₃) < 3 B(K₂)`, `B(K₄) < 6 B(K₂)`).

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.GluedModes

open Matrix

variable {ι K : Type*} [Fintype ι] [DecidableEq ι] [CommRing K]

/-- The column block `𝟙 ⊗ I`: `U (i, a) j = δᵢⱼ`. -/
def colOnes (n : ℕ) : Matrix (ι × Fin n) ι K := fun p j => if p.1 = j then 1 else 0

/-- The row block `𝟙ᵀ ⊗ Y`: `V i (j, b) = Y i j`. -/
def rowY (n : ℕ) (Y : Matrix ι ι K) : Matrix ι (ι × Fin n) K := fun i p => Y i p.1

theorem blockDiag_inv (n : ℕ) (X : Matrix ι ι K) (hX : IsUnit X.det) :
    (blockDiagonal (fun _ : Fin n => X))⁻¹ = blockDiagonal (fun _ : Fin n => X⁻¹) := by
  apply inv_eq_left_inv
  rw [← blockDiagonal_mul]
  simp only [nonsing_inv_mul X hX]
  exact blockDiagonal_one

theorem rowY_blockDiag_colOnes (n : ℕ) (Y Z : Matrix ι ι K) :
    rowY n Y * blockDiagonal (fun _ : Fin n => Z) * colOnes n = (n : K) • (Y * Z) := by
  ext i j
  simp only [mul_apply, rowY, colOnes, blockDiagonal_apply, Fintype.sum_prod_type, smul_apply (A := _),
    smul_eq_mul]
  simp only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [Finset.sum_comm]
  simp [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_apply]

/-- **Block Sylvester identity.** `det(blockDiag X − (𝟙 ⊗ I)(𝟙ᵀ ⊗ Y)) = (det X)^{n} ·
det(1 − n Y X⁻¹)`, and so `= (det X)^{n−1} det(X − n Y)` for `n ≥ 1`. -/
theorem det_blockDiag_sub_J (n : ℕ) (X Y : Matrix ι ι K) (hX : IsUnit X.det) :
    det (blockDiagonal (fun _ : Fin (n + 1) => X) - colOnes (n + 1) * rowY (n + 1) Y) =
      X.det ^ n * det (X - ((n + 1 : ℕ) : K) • Y) := by
  have hB : IsUnit (blockDiagonal (fun _ : Fin (n + 1) => X)).det := by
    rw [det_blockDiagonal, Finset.prod_const]; exact hX.pow _
  rw [sub_eq_add_neg, ← Matrix.neg_mul, det_add_mul _ _ hB, blockDiag_inv _ X hX,
    Matrix.mul_neg, rowY_blockDiag_colOnes, det_blockDiagonal, Finset.prod_const,
    Finset.card_univ, Fintype.card_fin]
  have hXX : X⁻¹ * X = 1 := nonsing_inv_mul X hX
  have key : X - ((n + 1 : ℕ) : K) • Y = (1 + -(((n + 1 : ℕ) : K) • (Y * X⁻¹))) * X := by
    rw [add_mul, one_mul, neg_mul, smul_mul_assoc, Matrix.mul_assoc, hXX, Matrix.mul_one,
      sub_eq_add_neg]
  rw [key, det_mul, pow_succ]
  ring

/-- **The glued level.** With `X = 1 + ε(M + (n+1) C)` and `Y = εC`, `X − (n+1) Y = 1 + εM`. -/
theorem det_glued_level (n : ℕ) (ε : K) (M C : Matrix ι ι K)
    (hX : IsUnit (1 + ε • (M + ((n + 1 : ℕ) : K) • C)).det) :
    det (blockDiagonal (fun _ : Fin (n + 1) => 1 + ε • (M + ((n + 1 : ℕ) : K) • C)) -
        colOnes (n + 1) * rowY (n + 1) (ε • C)) =
      (1 + ε • (M + ((n + 1 : ℕ) : K) • C)).det ^ n * det (1 + ε • M) := by
  rw [det_blockDiag_sub_J n _ _ hX]
  congr 2
  rw [smul_add, smul_comm ε (((n + 1 : ℕ) : K)) C]
  abel

/-- **Rank one.** `det(Z + t eₖeₖᵀ) = det Z · (1 + t (Z⁻¹)ₖₖ)`. -/
theorem det_rank_one (Z : Matrix ι ι K) (hZ : IsUnit Z.det) (k : ι) (t : K) :
    det (Z + replicateCol Unit (Pi.single k t) * replicateRow Unit (Pi.single k (1 : K))) =
      Z.det * (1 + t * Z⁻¹ k k) := by
  rw [det_add_replicateCol_mul_replicateRow (ι := Unit) hZ]
  congr 1
  rw [Matrix.det_unique]
  simp [mul_apply, replicateRow, replicateCol, Pi.single_apply, mul_comm]

end QOU.MassTheory.MTower.GluedModes
