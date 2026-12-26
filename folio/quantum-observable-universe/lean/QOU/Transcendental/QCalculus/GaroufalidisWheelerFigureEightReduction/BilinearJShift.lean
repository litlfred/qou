import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.Defs

/-!
# `GaroufalidisWheelerFigureEightReduction`, step 3 of 8: `bilinearJ_shift`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightReduction.lean`.

Archimedean step: T2 bilinearJ_shift
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

/-- `J` at `z − i + lτ`, for `i, l ∈ {0, 1}`, read off the rows of `V(Sx)` and of `V(x)`. -/
theorem bilinearJ_shift {z τ : ℂ} (h0 : τ ≠ 0) (i l : ℕ) :
    bilinearJ (z - i + l * τ) τ = g00 (z / τ + i * (-1 / τ)) (-1 / τ) * g01 (z + l * τ) τ -
      τ⁻¹ * g01 (z / τ + i * (-1 / τ)) (-1 / τ) * g00 (z + l * τ) τ := by
  have p : ∀ (x : ℂ) (n : ℤ), e (x + n) = e x := fun x n => by rw [e_add, e_int, mul_one]
  have c1 : z - i + l * τ = z + l * τ + ((-(i : ℤ) : ℤ) : ℂ) := by push_cast; ring
  have c2 : (z - i + l * τ) / τ = z / τ + i * (-1 / τ) + ((l : ℤ) : ℂ) := by
    push_cast; field_simp; ring
  rw [bilinearJ, c2]
  simp only [g00, g01, p]
  rw [c1]
  simp only [p]

end QOU.QCalculus.GaroufalidisWheelerFigureEight
