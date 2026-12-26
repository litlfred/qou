/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.MiddleCoefficient.SinhMulSinh

set_option autoImplicit false

/-!
# MiddleCoefficient: `recMid_mul_sinh`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

/-- the numerator of the cosine of the exterior angle at the edge `x`, with step `h` -/
noncomputable def angleNum (h x f a b c d : ℝ) : ℝ :=
  (Real.cosh x ^ 2 - Real.cosh h ^ 2) * Real.cosh f + Real.cosh h * (Real.cosh a * Real.cosh c + Real.cosh b * Real.cosh d)
    - Real.cosh x * (Real.cosh a * Real.cosh d + Real.cosh b * Real.cosh c)

theorem recMid_mul_sinh {h x f a b c d : ℝ} {α A B C P Q S : ℤ}
    (hα : 2 * α * h = a + f + c - 3 * h) (hA : 2 * A * h = x + a + b - 3 * h)
    (hB : 2 * B * h = x + c + d - 3 * h) (hC : 2 * C * h = b + f + d - 3 * h)
    (hP : 2 * P * h = x + f + b + c - 4 * h) (hQ : 2 * Q * h = x + f + a + d - 4 * h)
    (hS : 2 * S * h = a + b + c + d - 4 * h) :
    recMid (Real.exp h + (Real.exp h)⁻¹) α A B C P Q S * Real.sinh h ^ 5 =
      -(Real.sinh x / 2) * angleNum h x f a b c d := by
  have z := zInt_mul_sinh h
  have e : recMid (Real.exp h + (Real.exp h)⁻¹) α A B C P Q S * Real.sinh h ^ 5 =
      Real.sinh (x - h) * Real.sinh x * Real.sinh (x + h) *
        (Real.sinh ((b + f + d - h) / 2) * Real.sinh ((b + d - f - h) / 2)) -
      Real.sinh (x - h) * ((Real.sinh ((c + d - x - h) / 2) * Real.sinh ((x + c - d + h) / 2)) *
        (Real.sinh ((a + b - x - h) / 2) * Real.sinh ((x + a - b + h) / 2))) -
      Real.sinh (x + h) * ((Real.sinh ((x + a + b - h) / 2) * Real.sinh ((x + b - a - h) / 2)) *
        (Real.sinh ((x + c + d - h) / 2) * Real.sinh ((x + d - c - h) / 2))) := by
    have e1 : Real.sinh (x - h) = Real.sinh ((A + B - S : ℤ) * h) := by congr 1; push_cast; linarith
    have e2 : Real.sinh x = Real.sinh ((A + B - S + 1 : ℤ) * h) := by congr 1; push_cast; linarith
    have e3 : Real.sinh (x + h) = Real.sinh ((A + B - S + 2 : ℤ) * h) := by congr 1; push_cast; linarith
    have e4 : Real.sinh ((b + f + d - h) / 2) = Real.sinh ((C + 1 : ℤ) * h) := by congr 1; push_cast; linarith
    have e5 : Real.sinh ((b + d - f - h) / 2) = Real.sinh ((S - α : ℤ) * h) := by congr 1; push_cast; linarith
    have e6 : Real.sinh ((c + d - x - h) / 2) = Real.sinh ((S - A : ℤ) * h) := by congr 1; push_cast; linarith
    have e7 : Real.sinh ((x + c - d + h) / 2) = Real.sinh ((P - C + 1 : ℤ) * h) := by congr 1; push_cast; linarith
    have e8 : Real.sinh ((a + b - x - h) / 2) = Real.sinh ((S - B : ℤ) * h) := by congr 1; push_cast; linarith
    have e9 : Real.sinh ((x + a - b + h) / 2) = Real.sinh ((Q - C + 1 : ℤ) * h) := by congr 1; push_cast; linarith
    have e10 : Real.sinh ((x + a + b - h) / 2) = Real.sinh ((A + 1 : ℤ) * h) := by congr 1; push_cast; linarith
    have e11 : Real.sinh ((x + b - a - h) / 2) = Real.sinh ((P - α : ℤ) * h) := by congr 1; push_cast; linarith
    have e12 : Real.sinh ((x + c + d - h) / 2) = Real.sinh ((B + 1 : ℤ) * h) := by congr 1; push_cast; linarith
    have e13 : Real.sinh ((x + d - c - h) / 2) = Real.sinh ((Q - α : ℤ) * h) := by congr 1; push_cast; linarith
    rw [e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13]
    simp only [← z]
    unfold recMid
    ring
  rw [e]
  simp only [sinh_mul_sinh ((b + f + d - h) / 2), sinh_mul_sinh ((c + d - x - h) / 2),
    sinh_mul_sinh ((a + b - x - h) / 2), sinh_mul_sinh ((x + a + b - h) / 2), sinh_mul_sinh ((x + c + d - h) / 2)]
  rw [show (b + f + d - h) / 2 + (b + d - f - h) / 2 = b + d - h by ring,
    show (b + f + d - h) / 2 - (b + d - f - h) / 2 = f by ring,
    show (c + d - x - h) / 2 + (x + c - d + h) / 2 = c by ring,
    show (c + d - x - h) / 2 - (x + c - d + h) / 2 = -(x + h - d) by ring,
    show (a + b - x - h) / 2 + (x + a - b + h) / 2 = a by ring,
    show (a + b - x - h) / 2 - (x + a - b + h) / 2 = -(x + h - b) by ring,
    show (x + a + b - h) / 2 + (x + b - a - h) / 2 = x - h + b by ring,
    show (x + a + b - h) / 2 - (x + b - a - h) / 2 = a by ring,
    show (x + c + d - h) / 2 + (x + d - c - h) / 2 = x - h + d by ring,
    show (x + c + d - h) / 2 - (x + d - c - h) / 2 = c by ring, Real.cosh_neg, Real.cosh_neg]
  have r1 := Real.cosh_sq x
  have r2 := Real.cosh_sq h
  unfold angleNum
  simp only [Real.cosh_add, Real.cosh_sub, Real.sinh_add, Real.sinh_sub]
  generalize Real.cosh x = Cx at *
  generalize Real.sinh x = Sx at *
  generalize Real.cosh h = C at *
  generalize Real.sinh h = S at *
  generalize Real.cosh a = Ca at *
  generalize Real.cosh b = Cb at *
  generalize Real.sinh b = Sb at *
  generalize Real.cosh c = Cc at *
  generalize Real.cosh d = Cd at *
  generalize Real.sinh d = Sd at *
  generalize Real.cosh f = Cf at *
  linear_combination (-(C * Sx * (C ^ 2 * Cb * Cd - C * Cf - Cb * Cd * S ^ 2) / 2)) * r1 -
    (Sx * (C * Cb * Cd - Ca * Cd * Cx - Cb * Cc * Cx + Cf * Cx ^ 2) / 2) * r2

end QOU.TaylorWoodward
