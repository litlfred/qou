import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic.LinearCombination

/-!
# Entries of elements of `SL₂` over a commutative ring

The determinant relation, the unimodularity of the lower row, and the lower row of the inverse,
over any commutative ring `R`.
-/

open scoped MatrixGroups

namespace MathlibExt.SLTwoEntries

variable {R : Type*} [CommRing R]

/-- `ad - bc = 1`. -/
theorem det_eq (σ : SL(2, R)) : σ.1 0 0 * σ.1 1 1 - σ.1 0 1 * σ.1 1 0 = 1 := by
  rw [← σ.1.det_fin_two]; exact σ.2

/-- The lower row is unimodular. -/
theorem isCoprime_row (σ : SL(2, R)) : IsCoprime (σ.1 1 0) (σ.1 1 1) :=
  ⟨-σ.1 0 1, σ.1 0 0, by linear_combination det_eq σ⟩

/-- The entry `c` of the inverse is `-c`. -/
theorem inv_c (σ : SL(2, R)) : (σ⁻¹).1 1 0 = -σ.1 1 0 := by
  simp [σ.1.adjugate_fin_two]

/-- The entry `d` of the inverse is `a`. -/
theorem inv_d (σ : SL(2, R)) : (σ⁻¹).1 1 1 = σ.1 0 0 := by
  simp [σ.1.adjugate_fin_two]

end MathlibExt.SLTwoEntries
