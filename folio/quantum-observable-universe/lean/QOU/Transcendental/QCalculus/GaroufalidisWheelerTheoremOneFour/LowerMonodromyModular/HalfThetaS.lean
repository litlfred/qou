/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.HalfThetaConstNe
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `halfTheta_S`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `halfTheta_S`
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

theorem halfTheta_S (x : ℂ) {τ : ℂ} (h : τ ≠ 0) : halfTheta (x / τ) (-1 / τ) = halfThetaConst τ * e (x ^ 2 / (2 * τ)) * halfTheta x τ := by
  change e (x / τ / 2) * th (x / τ) (-1 / τ) = halfThetaConst τ * e (x ^ 2 / (2 * τ)) * (e (x / 2) * th x τ)
  unfold halfThetaConst
  rw [th_S x h]
  have h1 : e (x / τ / 2) * e ((x + (τ - 1) / 2) ^ 2 / (2 * τ)) = e ((τ - 1) ^ 2 / (8 * τ)) * e (x ^ 2 / (2 * τ)) * e (x / 2) := by
    rw [← e_add, ← e_add, ← e_add]; congr 1; field_simp; ring
  linear_combination ((-I * τ) ^ (1 / 2 : ℂ) * th x τ) * h1

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
