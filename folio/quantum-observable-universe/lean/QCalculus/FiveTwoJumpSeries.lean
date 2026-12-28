/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FiveTwoStokesSource

/-!
# The series of Borel Stokes constants of `5₂`

`S⁺(q)` and `S⁻(q)` are the Stokes matrices of `QCalculus.FiveTwoStokesSource`. The jump of the Borel sums across the
imaginary axis needs quotients by one diagonal entry with constant term `1`:

* `S⁺₁₀/S⁺₀₀`, `S⁺₂₀/S⁺₀₀` and `1 − 1/S⁺₀₀ = (S⁺₀₀ − 1)/S⁺₀₀`,
* `S⁻₀₁/S⁻₁₁`, `S⁻₂₁/S⁻₁₁` and `1 − 1/S⁻₁₁`.

For the third saddle point the quotients are

* `(S⁻₁₁(1 − S⁻₂₂) + S⁻₁₂S⁻₂₁)/S⁻₁₁`, `−S⁻₁₂/S⁻₁₁` and `(S⁻₀₂S⁻₁₁ − S⁻₁₂S⁻₀₁)/S⁻₁₁`,
* `(S⁺₀₀(1 − S⁺₂₂) + S⁺₀₂S⁺₂₀)/S⁺₀₀`, `−S⁺₀₂/S⁺₀₀` and `(S⁺₁₂S⁺₀₀ − S⁺₀₂S⁺₁₀)/S⁺₀₀`.

They are defined over any commutative ring, since the diagonal entries have constant term `1`. So over `ℤ` their
coefficients are integers. Their constant terms are in `jump_zero`, `third_zero`. The analytic use is
`QOU.Transcendental.QCalculus.FiveTwoResurgence`.
-/

namespace QCalculus.FiveTwoStokesQSeries

open PowerSeries

variable {R : Type*} [CommRing R]

/-- `E/A` for a series `A` with constant term `1`. -/
noncomputable def quot (E A : PowerSeries R) : PowerSeries R := E * invOfUnit A 1

lemma mul_quot {A : PowerSeries R} (h : constantCoeff A = 1) (E : PowerSeries R) : A * quot E A = E := by
  rw [quot, mul_left_comm, mul_invOfUnit A 1 (by rw [h, Units.val_one]), mul_one]

lemma constantCoeff_quot {A : PowerSeries R} (h : constantCoeff A = 1) (E : PowerSeries R) :
    constantCoeff (quot E A) = constantCoeff E := by
  have := congrArg constantCoeff (mul_quot h E)
  rwa [map_mul, h, one_mul] at this

variable (R)

/-- `1 − 1/S⁺₀₀`: the constants of `Φ₁` itself. -/
noncomputable def selfPlus : PowerSeries R := quot ((stokesPlus R).a00 - 1) (stokesPlus R).a00

/-- `S⁺₂₀/S⁺₀₀`: the constants of the third saddle point. -/
noncomputable def thirdPlus : PowerSeries R := quot (stokesPlus R).a20 (stokesPlus R).a00

/-- `−S⁺₁₀/S⁺₀₀`: the constants of the conjugate saddle point. -/
noncomputable def conjPlus : PowerSeries R := quot (-(stokesPlus R).a10) (stokesPlus R).a00

/-- `1 − 1/S⁻₁₁`: the constants of `Φ₁` itself, for the mirror image. -/
noncomputable def selfMinus : PowerSeries R := quot ((stokesMinus R).a11 - 1) (stokesMinus R).a11

/-- `S⁻₂₁/S⁻₁₁`: the constants of the third saddle point, for the mirror image. -/
noncomputable def thirdMinus : PowerSeries R := quot (stokesMinus R).a21 (stokesMinus R).a11

/-- `−S⁻₀₁/S⁻₁₁`: the constants of the conjugate saddle point, for the mirror image. -/
noncomputable def conjMinus : PowerSeries R := quot (-(stokesMinus R).a01) (stokesMinus R).a11

/-- The six constant terms, and those of the two denominators. -/
theorem jump_zero : (constantCoeff (stokesPlus R).a00 = 1 ∧ constantCoeff (stokesMinus R).a11 = 1) ∧
    (constantCoeff (selfPlus R) = 0 ∧ constantCoeff (thirdPlus R) = -3 ∧ constantCoeff (conjPlus R) = 0) ∧
    constantCoeff (selfMinus R) = 0 ∧ constantCoeff (thirdMinus R) = 0 ∧ constantCoeff (conjMinus R) = 0 := by
  have p := stokesPlus_zero (R := R)
  have m := stokesMinus_zero (R := R)
  simp only [ArrayThree.Mat3.map, ArrayThree.Mat3.mk.injEq] at p m
  obtain ⟨p00, -, -, p10, -, -, p20, -, -⟩ := p
  obtain ⟨-, m01, -, -, m11, -, -, m21, -⟩ := m
  refine ⟨⟨p00, m11⟩, ⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · rw [selfPlus, constantCoeff_quot p00, map_sub, map_one, p00, sub_self]
  · rw [thirdPlus, constantCoeff_quot p00, p20]
  · rw [conjPlus, constantCoeff_quot p00, map_neg, p10, neg_zero]
  · rw [selfMinus, constantCoeff_quot m11, map_sub, map_one, m11, sub_self]
  · rw [thirdMinus, constantCoeff_quot m11, m21]
  · rw [conjMinus, constantCoeff_quot m11, map_neg, m01, neg_zero]

/-- The constants of the third saddle point itself, at `5₂`. -/
noncomputable def realSelf : PowerSeries R :=
  quot ((stokesMinus R).a11 * (1 - (stokesMinus R).a22) + (stokesMinus R).a12 * (stokesMinus R).a21) (stokesMinus R).a11

/-- `−S⁻₁₂/S⁻₁₁`: the constants of `Φ₁` at the third saddle point. -/
noncomputable def realOne : PowerSeries R := quot (-(stokesMinus R).a12) (stokesMinus R).a11

/-- The constants of the conjugate saddle point at the third one. -/
noncomputable def realTwo : PowerSeries R :=
  quot ((stokesMinus R).a02 * (stokesMinus R).a11 - (stokesMinus R).a12 * (stokesMinus R).a01) (stokesMinus R).a11

/-- The constants of the third saddle point itself, for the mirror image. -/
noncomputable def realSelf' : PowerSeries R :=
  quot ((stokesPlus R).a00 * (1 - (stokesPlus R).a22) + (stokesPlus R).a02 * (stokesPlus R).a20) (stokesPlus R).a00

/-- `−S⁺₀₂/S⁺₀₀`: the constants of `Φ₁` at the third saddle point, for the mirror image. -/
noncomputable def realOne' : PowerSeries R := quot (-(stokesPlus R).a02) (stokesPlus R).a00

/-- The constants of the conjugate saddle point at the third one, for the mirror image. -/
noncomputable def realTwo' : PowerSeries R :=
  quot ((stokesPlus R).a12 * (stokesPlus R).a00 - (stokesPlus R).a02 * (stokesPlus R).a10) (stokesPlus R).a00

/-- The constant terms at the third saddle point. -/
theorem third_zero : (constantCoeff (realSelf R) = 0 ∧ constantCoeff (realOne R) = 3 ∧ constantCoeff (realTwo R) = 3) ∧
    constantCoeff (realSelf' R) = 0 ∧ constantCoeff (realOne' R) = 0 ∧ constantCoeff (realTwo' R) = 0 := by
  have p := stokesPlus_zero (R := R)
  have m := stokesMinus_zero (R := R)
  simp only [ArrayThree.Mat3.map, ArrayThree.Mat3.mk.injEq] at p m
  obtain ⟨p00, -, p02, p10, -, p12, p20, -, p22⟩ := p
  obtain ⟨-, m01, m02, -, m11, m12, -, m21, m22⟩ := m
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · rw [realSelf, constantCoeff_quot m11]; simp [m11, m22, m21]
  · rw [realOne, constantCoeff_quot m11]; simp [m12]
  · rw [realTwo, constantCoeff_quot m11]; simp [m11, m02, m01]
  · rw [realSelf', constantCoeff_quot p00]; simp [p00, p22, p02]
  · rw [realOne', constantCoeff_quot p00]; simp [p02]
  · rw [realTwo', constantCoeff_quot p00]; simp [p00, p12, p02]

/-- **Two equal pairs of entries:** `S⁻₁₁ = S⁺₀₀` and `S⁻₁₂ = S⁺₂₀`, `S⁻₂₁ = S⁺₀₂`. -/
theorem stokes_entries : (stokesMinus R).a11 = (stokesPlus R).a00 ∧ (stokesMinus R).a12 = (stokesPlus R).a20 ∧
    (stokesMinus R).a21 = (stokesPlus R).a02 := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [stokesPlus, stokesMinus, ArrayThree.Mat3.mul, ArrayThree.Mat3.tr, leftPlus, leftMinus, rightPlus, rightMinus, flip,
      stokesForm] <;> ring

/-- **The relations between the Stokes constants of the three series of `5₂`.** The third series does not occur in its own
singularities, and its constants at the two complex saddle points are equal, up to sign, to those of the third series at the
first saddle point. -/
theorem jump_relations : selfMinus R = selfPlus R ∧ (realSelf R = 0 ∧ realSelf' R = 0) ∧
    (realOne R = -thirdPlus R ∧ realTwo R = -thirdPlus R) ∧ realOne' R = -thirdMinus R ∧ realTwo' R = -thirdMinus R := by
  obtain ⟨e1, e2, e3⟩ := stokes_entries R
  have qn : ∀ E A : PowerSeries R, quot (-E) A = -quot E A := fun E A => by rw [quot, quot, neg_mul]
  have d := det_stokesPlus R
  have d' := det_stokesMinus R
  have o := tr_stokesPlus_mul_stokesMinus R
  simp only [ArrayThree.Mat3.mul, ArrayThree.Mat3.tr, ArrayThree.Mat3.one, ArrayThree.Mat3.mk.injEq] at o
  simp only [ArrayThree.Mat3.det] at d d'
  obtain ⟨o00, o01, o02, o10, o11, o12, o20, o21, o22⟩ := o
  obtain ⟨P, hP⟩ : ∃ P, P = stokesPlus R := ⟨_, rfl⟩
  obtain ⟨M, hM⟩ : ∃ M, M = stokesMinus R := ⟨_, rfl⟩
  rw [← hP, ← hM] at e1 e2 e3
  rw [← hP] at d
  rw [← hM] at d'
  rw [← hP, ← hM] at o00 o01 o02 o10 o11 o12 o20 o21 o22
  -- each matrix consists of the cofactors of the other one
  have c1 : P.a20 = M.a01 * M.a12 - M.a02 * M.a11 := by
    linear_combination o00 * (M.a01 * M.a12 - M.a02 * M.a11) - o01 * (M.a00 * M.a12 - M.a02 * M.a10) +
      o02 * (M.a00 * M.a11 - M.a01 * M.a10) - P.a20 * d'
  have c2 : P.a00 = M.a11 * M.a22 - M.a12 * M.a21 := by
    linear_combination o00 * (M.a11 * M.a22 - M.a12 * M.a21) - o01 * (M.a10 * M.a22 - M.a12 * M.a20) +
      o02 * (M.a10 * M.a21 - M.a11 * M.a20) - P.a00 * d'
  have c3 : M.a11 = P.a00 * P.a22 - P.a02 * P.a20 := by
    linear_combination -(P.a01 * P.a22 - P.a02 * P.a21) * o01 + (P.a00 * P.a22 - P.a02 * P.a20) * o11 -
      (P.a00 * P.a21 - P.a01 * P.a20) * o21 - M.a11 * d
  have c4 : M.a21 = P.a02 * P.a10 - P.a00 * P.a12 := by
    linear_combination (P.a01 * P.a12 - P.a02 * P.a11) * o01 - (P.a00 * P.a12 - P.a02 * P.a10) * o11 +
      (P.a00 * P.a11 - P.a01 * P.a10) * o21 - M.a21 * d
  refine ⟨?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · rw [selfMinus, selfPlus, ← hP, ← hM, e1]
  · rw [realSelf, ← hM, show M.a11 * (1 - M.a22) + M.a12 * M.a21 = 0 by linear_combination c2 + e1, quot, zero_mul]
  · rw [realSelf', ← hP, show P.a00 * (1 - P.a22) + P.a02 * P.a20 = 0 by linear_combination c3 - e1, quot, zero_mul]
  · rw [realOne, thirdPlus, ← hP, ← hM, qn, e1, e2]
  · rw [realTwo, thirdPlus, ← hP, ← hM, show M.a02 * M.a11 - M.a12 * M.a01 = -P.a20 by linear_combination c1, qn, e1]
  · rw [realOne', thirdMinus, ← hP, ← hM, qn, e1, e3]
  · rw [realTwo', thirdMinus, ← hP, ← hM, show P.a12 * P.a00 - P.a02 * P.a10 = -M.a21 by linear_combination c4, qn, e1]

end QCalculus.FiveTwoStokesQSeries
