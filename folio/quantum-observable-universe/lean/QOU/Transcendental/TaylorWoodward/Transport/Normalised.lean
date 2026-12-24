/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillationBound
import QOU.Transcendental.TaylorWoodward.ThreeTermComparison

set_option autoImplicit false

/-!
# Transport: `normalised`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace}

/-- the three-term recurrence at the tetrahedron `y`, with step `h` -/
def Rec (h : ℝ) (y : EdgeSpace) (U₁ U₀ U₂ : ℝ) : Prop :=
  Real.sinh (y.1 - h) * √(faceProd (shift y h)) * U₁ + Real.sinh (y.1 + h) * √(faceProd (shift y (-h))) * U₂ =
    2 * Real.sinh y.1 * angleTop h y * U₀

/-- the recurrence for the normalised values `√g U` -/
theorem normalised {h : ℝ} {y : EdgeSpace} {U₁ U₀ U₂ C : ℝ} (hy : y ∈ edgeDom)
    (h1 : shift y h ∈ edgeDom) (h2 : shift y (-h) ∈ edgeDom) (h3 : shift y (2 * h) ∈ edgeDom) (h4 : shift y (-(2 * h)) ∈ edgeDom)
    (r : Rec h y U₁ U₀ U₂)
    (o1 : |gg (shift y h) / √(gg (shift y (2 * h)) * gg y) - 1| ≤ C * h ^ 2)
    (o2 : |gg (shift y (-h)) / √(gg (shift y (-(2 * h))) * gg y) - 1| ≤ C * h ^ 2)
    (o3 : |2 * Real.sinh y.1 * angleTop h y / (Real.sinh (y.1 - h) * Real.sinh (y.1 + h)) / gg y - 2 * edgeCos y| ≤ C * h ^ 2) :
    |√(gg (shift y (2 * h))) * U₁ + √(gg (shift y (-(2 * h)))) * U₂ - 2 * edgeCos y * (√(gg y) * U₀)| ≤
      C * h ^ 2 * (|√(gg (shift y (2 * h))) * U₁| + |√(gg (shift y (-(2 * h)))) * U₂| + |√(gg y) * U₀|) := by
  have s1 : 0 < Real.sinh (y.1 - h) := Real.sinh_pos_iff.2 (by simpa [sub_eq_add_neg] using h2.1)
  have s2 : 0 < Real.sinh (y.1 + h) := Real.sinh_pos_iff.2 (by simpa using h1.1)
  have g0 := gg_pos hy
  have g1 := gg_pos h3
  have g2 := gg_pos h4
  have q0 := Real.sqrt_pos.2 g0
  have q1 := Real.sqrt_pos.2 g1
  have q2 := Real.sqrt_pos.2 g2
  have e1 : gg (shift y h) / √(gg (shift y (2 * h)) * gg y) * (√(gg (shift y (2 * h))) * U₁) =
      √(faceProd (shift y h)) / Real.sinh (y.1 + h) * U₁ / √(gg y) := by
    rw [Real.sqrt_mul g1.le, show gg (shift y h) = √(faceProd (shift y h)) / Real.sinh (y.1 + h) from rfl]
    generalize √(gg (shift y (2 * h))) = Q at *
    field_simp
  have e2 : gg (shift y (-h)) / √(gg (shift y (-(2 * h))) * gg y) * (√(gg (shift y (-(2 * h)))) * U₂) =
      √(faceProd (shift y (-h))) / Real.sinh (y.1 - h) * U₂ / √(gg y) := by
    rw [Real.sqrt_mul g2.le, show gg (shift y (-h)) = √(faceProd (shift y (-h))) / Real.sinh (y.1 - h) from rfl]
    generalize √(gg (shift y (-(2 * h)))) = Q at *
    field_simp
  have e3 : 2 * Real.sinh y.1 * angleTop h y / (Real.sinh (y.1 - h) * Real.sinh (y.1 + h)) / gg y * (√(gg y) * U₀) =
      2 * Real.sinh y.1 * angleTop h y * U₀ / (Real.sinh (y.1 - h) * Real.sinh (y.1 + h)) / √(gg y) := by
    have : gg y = √(gg y) * √(gg y) := (Real.mul_self_sqrt g0.le).symm
    generalize √(gg y) = Q at *
    rw [this]; field_simp
  have e4 : √(faceProd (shift y h)) / Real.sinh (y.1 + h) * U₁ / √(gg y) +
      √(faceProd (shift y (-h))) / Real.sinh (y.1 - h) * U₂ / √(gg y) =
      2 * Real.sinh y.1 * angleTop h y * U₀ / (Real.sinh (y.1 - h) * Real.sinh (y.1 + h)) / √(gg y) := by
    rw [← r]; field_simp
  rw [← e1, ← e2, ← e3] at e4
  generalize gg (shift y h) / √(gg (shift y (2 * h)) * gg y) = A at *
  generalize gg (shift y (-h)) / √(gg (shift y (-(2 * h))) * gg y) = B at *
  generalize 2 * Real.sinh y.1 * angleTop h y / (Real.sinh (y.1 - h) * Real.sinh (y.1 + h)) / gg y = M at *
  generalize √(gg (shift y (2 * h))) * U₁ = V₁ at *
  generalize √(gg (shift y (-(2 * h)))) * U₂ = V₂ at *
  generalize √(gg y) * U₀ = V₀ at *
  rw [show V₁ + V₂ - 2 * edgeCos y * V₀ = -((A - 1) * V₁) + -((B - 1) * V₂) + (M - 2 * edgeCos y) * V₀ by
    linear_combination e4]
  refine (abs_add_three _ _ _).trans ?_
  rw [abs_neg, abs_neg, abs_mul, abs_mul, abs_mul, mul_add, mul_add]
  gcongr

end EdgeSpace

end

end QOU.TaylorWoodward
