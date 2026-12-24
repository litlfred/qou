/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.HalfThetaS

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `thetaRatio_S`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `thetaRatio_S`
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

/-- the quotient of two values of `halfTheta` -/
noncomputable def thetaRatio (x y τ : ℂ) : ℂ := halfTheta x τ / halfTheta y τ

theorem thetaRatio_S (x y : ℂ) {τ : ℂ} (h : τ ≠ 0) {x' y' : ℂ} (hx : x' = x / τ) (hy : y' = y / τ) :
    thetaRatio x' y' (-1 / τ) = e ((x ^ 2 - y ^ 2) / (2 * τ)) * thetaRatio x y τ := by
  subst hx hy
  unfold thetaRatio
  rw [halfTheta_S x h, halfTheta_S y h, mul_assoc, mul_assoc, mul_div_mul_left _ _ (halfThetaConst_ne h), mul_div_mul_comm, ← e_sub, ← sub_div]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
