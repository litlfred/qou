import QOU.Transcendental.MathlibExt.PlaneCoordinates.OpTraceStandardFormThree

/-!
# Operators on the plane in coordinates, step 11 of 12: `opTrace_standardForm_inv`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.opTrace_standardForm_inv`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- **The invariant `3`-form on the positive definite `2 × 2` matrices** is a volume form, divided by the square of the determinant. -/
theorem opTrace_standardForm_inv (u : Planeˣ) (x : Fin 3 → Plane) :
    (matEntry u 0 0 * matEntry u 1 1 - matEntry u 0 1 * matEntry u 1 0) ^ 2 * opTrace (standardForm ℝ Plane 3 fun i => ((u⁻¹ : Planeˣ) : Plane) * x i) =
      -3 * det4 (entryVec u) (entryVec (x 0)) (entryVec (x 1)) (entryVec (x 2)) := by
  set D := matEntry u 0 0 * matEntry u 1 1 - matEntry u 0 1 * matEntry u 1 0 with hD
  have e (i j : Fin 2) := congrArg (fun a => matEntry a i j) u.inv_mul
  have e' (i j : Fin 2) := congrArg (fun a => matEntry a i j) u.mul_inv
  simp only [matEntry_mul, matEntry_one] at e e'
  have e00 := e 0 0
  have e01 := e 0 1
  have e10 := e 1 0
  have e11 := e 1 1
  simp only [Fin.isValue, if_true, zero_ne_one, one_ne_zero, if_false] at e00 e01 e10 e11
  have hD0 : D ≠ 0 := by
    intro h0
    have : (1 : ℂ) = 0 := by
      have h₁ : D * (matEntry (u⁻¹ : Planeˣ) 0 0 * matEntry (u⁻¹ : Planeˣ) 1 1 - matEntry (u⁻¹ : Planeˣ) 0 1 * matEntry (u⁻¹ : Planeˣ) 1 0) = 1 := by
        rw [hD]
        linear_combination (matEntry (u⁻¹ : Planeˣ) 1 0 * matEntry u 0 1 + matEntry (u⁻¹ : Planeˣ) 1 1 * matEntry u 1 1) * e00 + e11 -
          (matEntry (u⁻¹ : Planeˣ) 1 0 * matEntry u 0 0 + matEntry (u⁻¹ : Planeˣ) 1 1 * matEntry u 1 0) * e01
      rw [← h₁, h0, zero_mul]
    exact one_ne_zero this
  have i00 : D * matEntry (u⁻¹ : Planeˣ) 0 0 = matEntry u 1 1 := by rw [hD]; linear_combination matEntry u 1 1 * e00 - matEntry u 1 0 * e01
  have i01 : D * matEntry (u⁻¹ : Planeˣ) 0 1 = -matEntry u 0 1 := by rw [hD]; linear_combination matEntry u 0 0 * e01 - matEntry u 0 1 * e00
  have i10 : D * matEntry (u⁻¹ : Planeˣ) 1 0 = -matEntry u 1 0 := by rw [hD]; linear_combination matEntry u 1 1 * e10 - matEntry u 1 0 * e11
  have i11 : D * matEntry (u⁻¹ : Planeˣ) 1 1 = matEntry u 0 0 := by rw [hD]; linear_combination matEntry u 0 0 * e11 - matEntry u 0 1 * e10
  have rankOne (y : Plane) : adjMul (entryVec u) (entryVec y) = fun i => D * entryVec (((u⁻¹ : Planeˣ) : Plane) * y) i := by
    funext i
    fin_cases i
    · simp [adjMul, entryVec, matEntry_mul]; linear_combination -matEntry y 0 0 * i00 - matEntry y 1 0 * i01
    · simp [adjMul, entryVec, matEntry_mul]; linear_combination -matEntry y 0 1 * i10 - matEntry y 1 1 * i11
    · simp [adjMul, entryVec, matEntry_mul]; linear_combination -matEntry y 0 1 * i00 - matEntry y 1 1 * i01
    · simp [adjMul, entryVec, matEntry_mul]; linear_combination -matEntry y 0 0 * i10 - matEntry y 1 0 * i11
  have ht (P Q S : Fin 4 → ℂ) : tr3 (fun i => D * P i) (fun i => D * Q i) (fun i => D * S i) = D ^ 3 * tr3 P Q S := by
    simp only [tr3]; ring
  have h := tr3_adjMul (entryVec u) (entryVec (x 0)) (entryVec (x 1)) (entryVec (x 2))
  rw [rankOne, rankOne, rankOne, ht] at h
  have hD' : entryVec u 0 * entryVec u 1 - entryVec u 2 * entryVec u 3 = D := rfl
  rw [hD'] at h
  rw [opTrace_standardForm_three]
  refine mul_left_cancel₀ hD0 ?_
  linear_combination 3 * h

end MathlibExt.GeneralLinear
