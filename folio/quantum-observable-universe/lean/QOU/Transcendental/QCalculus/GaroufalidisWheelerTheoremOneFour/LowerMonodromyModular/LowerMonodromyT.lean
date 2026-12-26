/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.LowerMonodromyS

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerMonodromy_T`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `lowerMonodromy_T`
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

theorem lowerMonodromy_T (l j : Fin (n + 1)) : lowerMonodromy l j z p (τ + 1) = lowerMonodromy l j z p τ := by
  simp only [lowerMonodromy, monodromyDiag, monodromyCoef, thetaRatio_T, halfTheta_T, e_add, e_one, mul_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
