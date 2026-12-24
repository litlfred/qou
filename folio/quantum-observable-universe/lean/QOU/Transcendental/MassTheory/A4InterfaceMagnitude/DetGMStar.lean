import QOU.Transcendental.MassTheory.A4InterfaceMagnitude.UStarMemIoo

/-!
# `A4InterfaceMagnitude`, step 6 of 9: `detG_mStar`

Split from `QOU.Transcendental.MassTheory.A4InterfaceMagnitude` so that each module carries one archimedean step
(issue #12834). The file's overview is in `A4InterfaceMagnitude.lean`.

Archimedean step: T3 detG_mStar
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-- **`det(I + G)(√(u*(D))) = D`** for `D ∈ (0,1)`: the closed-form `m = √u*` hits any
prescribed determinant value `D`.  Uses `(√u)² = u` and the root identity. -/
theorem detG_mStar (D : ℝ) (hD0 : 0 < D) (hD1 : D < 1) :
    detG (Real.sqrt (uStar D)) = D := by
  have hu0 : 0 < uStar D := (uStar_mem_Ioo D hD0 hD1).1
  have husq : Real.sqrt (uStar D) ^ 2 = uStar D := Real.sq_sqrt (le_of_lt hu0)
  have hroot : 5 * uStar D ^ 2 - 6 * uStar D = D - 1 := uStar_root D (le_of_lt hD0)
  rw [detG_expand]
  -- 1 - 6 m² + 5 m⁴ with m² = u*: = 1 - 6u* + 5u*² = 1 + (D - 1) = D
  have hm4 : Real.sqrt (uStar D) ^ 4 = uStar D ^ 2 := by
    rw [show (4:ℕ) = 2 * 2 by rfl, pow_mul, husq]
  rw [husq, hm4]
  linarith [hroot]

end QOU.MassTheory.A4InterfaceMagnitude
