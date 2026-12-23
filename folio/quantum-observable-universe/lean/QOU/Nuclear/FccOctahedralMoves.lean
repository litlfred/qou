import QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

/-!
# Signed permutations and the twelve nearest neighbours of the FCC lattice

For each of the twelve nearest neighbours `e` a signed permutation matrix carries `(1, 1, 0)` to
`e` and permutes the twelve. Bean qou-pddf.
-/

set_option autoImplicit false

namespace QOU.Nuclear.FccOctahedralMoves

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

/-- A signed permutation matrix that carries `(1, 1, 0)` to `e`. -/
def fccRot (e : Fin 3 → ℤ) : Matrix (Fin 3) (Fin 3) ℤ :=
  if e 2 = 0 then !![e 0, 0, 0; 0, e 1, 0; 0, 0, 1]
  else if e 1 = 0 then !![e 0, 0, 0; 0, 0, e 2; 0, 1, 0]
  else !![0, e 1, 0; 0, 0, e 2; 1, 0, 0]

/-- The matrix is invertible, carries `(1, 1, 0)` to `e` and permutes the neighbours. -/
theorem fccRot_spec : ∀ e ∈ fccNearestNeighbors, (fccRot e).det ≠ 0 ∧
    Matrix.vecMul ![1, 1, 0] (fccRot e) = e ∧
    ∀ e' ∈ fccNearestNeighbors, Matrix.vecMul e' (fccRot e) ∈ fccNearestNeighbors := by
  decide

/-- Three of the neighbours are linearly independent. -/
theorem fcc_basis : (!![1, 1, 0; 1, 0, 1; 0, 1, 1] : Matrix (Fin 3) (Fin 3) ℤ).det ≠ 0 ∧
    ∀ i, (!![1, 1, 0; 1, 0, 1; 0, 1, 1] : Matrix (Fin 3) (Fin 3) ℤ) i ∈ fccNearestNeighbors := by
  decide

/-- The set of neighbours is symmetric. -/
theorem fcc_neg : ∀ e ∈ fccNearestNeighbors, -e ∈ fccNearestNeighbors := by decide

end QOU.Nuclear.FccOctahedralMoves
