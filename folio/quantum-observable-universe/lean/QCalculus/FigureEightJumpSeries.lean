/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FigureEightStokesDeterminant

/-!
# The two series of Borel Stokes constants of `4₁`

`S⁺(q)` is the Stokes matrix of `QCalculus.FigureEightStokesDeterminant`, with entries `S⁺₁₁ = 1 − 8q − …` and
`S⁺₂₁ = −9q − …`. The jump of the Borel sums across the imaginary axis needs the two quotients

* `diagJump = 1 − 1/S⁺₁₁`,
* `offJump = −S⁺₂₁/S⁺₁₁`.

They are defined over any commutative ring, since `S⁺₁₁` has constant term `1`. So over `ℤ` their coefficients are
integers. The analytic use is `QOU.Transcendental.QCalculus.FigureEightResurgence`.
-/

namespace QCalculus.FigureEightStokesQSeries

open PowerSeries Finset
open QCalculus.FigureEightRotated3DIndexConvention

variable (R : Type*) [CommRing R]

/-- `1/S⁺₁₁`, the formal inverse. -/
noncomputable def invDiag : PowerSeries R := invOfUnit (stokesPlus R).m00 1

/-- `1 − 1/S⁺₁₁`. -/
noncomputable def diagJump : PowerSeries R := 1 - invDiag R

/-- `−S⁺₂₁/S⁺₁₁`. -/
noncomputable def offJump : PowerSeries R := -(stokesPlus R).m10 * invDiag R

lemma stokesPlus_a : (stokesPlus R).m00 = G R 0 1 * G R 1 1 := by
  simp only [stokesPlus, halfGram, Mat2.mul]; ring

lemma stokesPlus_c : 2 * (stokesPlus R).m10 = G R 0 0 * G R 1 1 + G R 1 0 * G R 0 1 + 2 * (G R 0 1 * G R 1 1) := by
  simp only [stokesPlus, halfGram, Mat2.mul, G_one_eq]; ring

lemma constantCoeff_stokesPlus_a : constantCoeff (stokesPlus R).m00 = 1 := by
  have h0 := constantCoeff_G R 0 1
  have h1 := constantCoeff_G R 1 1
  have r : constantCoeff (weight1 R 1 0) = 1 := by simp [weight1, constantCoeff_E1]
  simp only [term, expo, map_mul, map_pow, map_neg, map_one, constantCoeff_X, constantCoeff_invQPoch] at h0 h1
  rw [stokesPlus_a, map_mul, h0, h1]
  simp [r]

lemma stokesPlus_a_mul_invDiag : (stokesPlus R).m00 * invDiag R = 1 :=
  mul_invOfUnit _ _ (by rw [constantCoeff_stokesPlus_a, Units.val_one])

lemma constantCoeff_diagJump : constantCoeff (diagJump R) = 0 := by
  have h := congrArg constantCoeff (stokesPlus_a_mul_invDiag R)
  rw [map_mul, constantCoeff_stokesPlus_a, one_mul, map_one] at h
  rw [diagJump, map_sub, map_one, h, sub_self]

lemma constantCoeff_offJump : constantCoeff (offJump R) = 0 := by
  have z : constantCoeff (stokesPlus R).m10 = 0 := by
    have hw : constantCoeff (halfWeight R 0 0) = -1 ∧ constantCoeff (halfWeight R 0 1) = 0 ∧
        constantCoeff (halfWeight R 1 0) = 0 := by
      have m : constantCoeff (PowerSeries.mk (fun i => if i = 0 then 0 else -2 * (i.divisors.card : R))) = 0 := by
        rw [← coeff_zero_eq_constantCoeff_apply, coeff_mk, if_pos rfl]
      refine ⟨?_, ?_, ?_⟩ <;> simp [halfWeight, constantCoeff_ratio, m]
    have hH : ∀ k, constantCoeff (H R k) = constantCoeff (term R 0 k 0) * constantCoeff (halfWeight R k 0) +
        constantCoeff (term R 0 k 1) * constantCoeff (halfWeight R k 1) := fun k => by
      rw [← coeff_zero_eq_constantCoeff_apply, H, coeff_mk, sum_range_succ, sum_range_succ, sum_range_zero,
        zero_add, map_add, coeff_zero_eq_constantCoeff_apply, coeff_zero_eq_constantCoeff_apply, map_mul, map_mul]
    simp only [stokesPlus, halfGram, Mat2.mul, G_one_eq, map_add, map_mul, hH, constantCoeff_G, hw]
    simp [term, expo, constantCoeff_invQPoch, hw]
  rw [offJump, map_mul, map_neg, z, neg_zero, zero_mul]

end QCalculus.FigureEightStokesQSeries
