/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.MonodromyCoefS

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `sigQ_S`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `sigQ_S`
-/

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b kappaU Mexp euler_cube_S)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf)

open scoped MatrixGroups

variable {n : ℕ}

variable (z : ℂ) (p : Param n) {τ : ℂ}

/-- the factor of weight `-1` -/
theorem sigQ_S (x : ℂ) (h : 0 < τ.im) : halfTheta (x / τ) (-1 / τ) / qPochInf (e (-1 / τ)) (e (-1 / τ)) ^ 3 =
    τ⁻¹ * (e (x ^ 2 / (2 * τ)) * (halfTheta x τ / qPochInf (e τ) (e τ) ^ 3)) := by
  have h0 : τ ≠ 0 := fun h1 => by simp [h1] at h
  rw [euler_cube_S h, halfTheta_S _ h0, show ((τ - 1) / 2) ^ 2 / (2 * τ) = (τ - 1) ^ 2 / (8 * τ) by field_simp; ring]
  change halfThetaConst τ * _ * _ / (τ * halfThetaConst τ * _) = _
  rw [show halfThetaConst τ * e (x ^ 2 / (2 * τ)) * halfTheta x τ = halfThetaConst τ * (e (x ^ 2 / (2 * τ)) * halfTheta x τ) by ring,
    show τ * halfThetaConst τ * qPochInf (e τ) (e τ) ^ 3 = halfThetaConst τ * (τ * qPochInf (e τ) (e τ) ^ 3) by ring, mul_div_mul_left _ _ (halfThetaConst_ne h0)]
  simp only [div_eq_mul_inv, mul_inv]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
