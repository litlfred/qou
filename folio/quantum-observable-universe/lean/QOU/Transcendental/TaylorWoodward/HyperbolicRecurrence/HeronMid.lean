/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.HyperbolicRecurrence.TriDetEq

set_option autoImplicit false

/-!
# HyperbolicRecurrence: `heron_mid`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

/-- `√` of the product of the two face determinants at an edge -/
noncomputable def faceRoot (x a b c d : ℝ) : ℝ := √(triDet x a b * triDet x c d)

/-- the four quantum integers of one face, at the midpoint of a step -/
theorem heron_mid (h : ℝ) (p q r : ℕ) :
    qInt (Real.exp h + (Real.exp h)⁻¹) (p + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (q + 1) *
      qInt (Real.exp h + (Real.exp h)⁻¹) (r + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + r + 3) *
      Real.sinh h ^ 4 =
    triDet ((p + q + 2) * h) ((p + r + 2) * h) ((q + r + 2) * h) / 4 := by
  have z := qInt_mul_sinh h
  rw [triDet_eq,
    show Real.sinh (((p + q + 2) * h + (p + r + 2) * h - (q + r + 2) * h) / 2) = Real.sinh ((p + 1 : ℕ) * h) by
      congr 1; push_cast; ring,
    show Real.sinh (((p + q + 2) * h + (q + r + 2) * h - (p + r + 2) * h) / 2) = Real.sinh ((q + 1 : ℕ) * h) by
      congr 1; push_cast; ring,
    show Real.sinh (((p + r + 2) * h + (q + r + 2) * h - (p + q + 2) * h) / 2) = Real.sinh ((r + 1 : ℕ) * h) by
      congr 1; push_cast; ring,
    show Real.sinh (((p + q + 2) * h + (p + r + 2) * h + (q + r + 2) * h) / 2) =
      Real.sinh ((p + q + r + 3 : ℕ) * h) by congr 1; push_cast; ring]
  simp only [← z]
  ring

end QOU.TaylorWoodward
