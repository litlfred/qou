/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesInversion.PhiInv
import QOU.Core.GaroufalidisWheeler.ModularLaw
import QOU.Core.GaroufalidisWheeler.ParameterMoves
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `halfThetaConst_ne`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `halfThetaConst_ne`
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

/-- the odd theta function `t^{1/2} θ(t; q)`, `t = e(x)` -/
noncomputable def halfTheta (x τ : ℂ) : ℂ := e (x / 2) * jacobiTheta (e x) (e τ)

/-- the factor of the inversion law of `halfTheta` -/
noncomputable def halfThetaConst (τ : ℂ) : ℂ := (-I * τ) ^ (1 / 2 : ℂ) * e ((τ - 1) ^ 2 / (8 * τ))

theorem halfThetaConst_ne {τ : ℂ} (h : τ ≠ 0) : halfThetaConst τ ≠ 0 :=
  mul_ne_zero (by simp [Complex.cpow_eq_zero_iff, h]) (e_ne_zero _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
