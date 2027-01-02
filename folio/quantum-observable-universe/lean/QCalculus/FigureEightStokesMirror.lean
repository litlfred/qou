/-
Copyright (c) 2027 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FigureEightStokesDeterminant

/-!
# The Stokes matrices of `4₁` and of its mirror image

The knot `4₁` is equal to its mirror image. The rule of `QCalculus.FiveTwoStokesMirror` for the mirror image,
`P S⁻ P = Uᵀ · shear (-3)` with `S⁺ = U · shear 3`, holds for `4₁` too. Here `U₂₁ = -U₁₂`, so the sign change
`diag(1,-1)` of one of the two series turns the data `(U, 3)` into the data `(Uᵀ, -3)` of the mirror image.

-- Ref: [garoufalidis-gu-marino2023peacock]
-/

namespace QCalculus.FigureEightStokesQSeries

open PowerSeries QCalculus.FigureEightRotated3DIndexConvention

variable (R : Type*) [CommRing R]

/-- The part of `S⁺` of `4₁` that belongs to the open upper half plane. -/
noncomputable def upper : Mat2 (PowerSeries R) := Mat2.mul (stokesPlus R) ⟨1, -3, 0, 1⟩

/-- `S⁺ = U · shear 3`, `P S⁻ P = Uᵀ · shear (-3)`, and `D = diag(1,-1)` turns `U` into `Uᵀ`, `shear 3` into
`shear (-3)` and so `S⁺` into `P S⁻ P`. -/
def SignChange : Prop :=
    stokesPlus R = Mat2.mul (upper R) ⟨1, 3, 0, 1⟩ ∧
    Mat2.mul ⟨0, 1, 1, 0⟩ (Mat2.mul (stokesMinus R) ⟨0, 1, 1, 0⟩) = Mat2.mul (upper R).trp ⟨1, -3, 0, 1⟩ ∧
    Mat2.mul ⟨1, 0, 0, -1⟩ (Mat2.mul (upper R) ⟨1, 0, 0, -1⟩) = (upper R).trp ∧
    Mat2.mul ⟨1, 0, 0, -1⟩ (Mat2.mul ⟨1, 3, 0, 1⟩ ⟨1, 0, 0, -1⟩) = (⟨1, -3, 0, 1⟩ : Mat2 (PowerSeries R)) ∧
    Mat2.mul ⟨1, 0, 0, -1⟩ (Mat2.mul (stokesPlus R) ⟨1, 0, 0, -1⟩) =
      Mat2.mul ⟨0, 1, 1, 0⟩ (Mat2.mul (stokesMinus R) ⟨0, 1, 1, 0⟩)

/-- **`4₁`: the mirror image is a change of sign of one series.** -/
theorem mirror_is_sign_change : SignChange R := by
  have hs : (halfGram R).m10 = (halfGram R).m01 := rfl
  have e : ∀ m : Mat2 (PowerSeries R), m = ⟨m.m00, m.m01, m.m10, m.m11⟩ := fun _ => rfl
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [e (stokesPlus R)]
    simp only [upper, Mat2.mul]
    congr 1 <;> ring1
  all_goals
    simp only [upper, stokesPlus, stokesMinus, Mat2.mul, Mat2.trp, hs]
    congr 1 <;> ring1

end QCalculus.FigureEightStokesQSeries
