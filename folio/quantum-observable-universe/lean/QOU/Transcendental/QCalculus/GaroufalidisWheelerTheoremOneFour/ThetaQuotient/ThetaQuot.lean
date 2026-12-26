/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ThetaQuotient.ThAddOne
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `theta_quot`

Quasi-periodicity of theta, and the theta quotient that relates the prefactors.

Archimedean step: T3 `theta_quot`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (euler_cube_S)

open MathlibExt.QPochhammerTheta

/-- the theta quotient that relates the prefactors -/
theorem theta_quot {τ : ℂ} (h : 0 < τ.im) (z β : ℂ) :
    τ * qPochInf (e τ) (e τ) ^ 3 * th (β + z - τ) τ * th ((β + 1) / τ) (-1 / τ) * th (z / τ) (-1 / τ) =
      e ((τ - 1 - β) * z / τ) * qPochInf (e (-1 / τ)) (e (-1 / τ)) ^ 3 * th (β - τ) τ * th z τ * th ((β + z + 1) / τ) (-1 / τ) := by
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
  rw [th_S _ hτ0, th_S _ hτ0, th_S _ hτ0, euler_cube_S h, th_sub_tau h, th_sub_tau h, th_add_one, th_add_one (β + z)]
  have hE : e (β + z) * e ((β + 1 + (τ - 1) / 2) ^ 2 / (2 * τ)) * e ((z + (τ - 1) / 2) ^ 2 / (2 * τ)) =
      e ((τ - 1 - β) * z / τ) * e (((τ - 1) / 2) ^ 2 / (2 * τ)) * e β * e ((β + z + 1 + (τ - 1) / 2) ^ 2 / (2 * τ)) := by
    simp only [← e_add]; congr 1; field_simp; ring
  linear_combination (-τ * qPochInf (e τ) (e τ) ^ 3 * th (β + z) τ * th β τ * th z τ * ((-I * τ) ^ (1 / 2 : ℂ)) ^ 2) * hE

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
