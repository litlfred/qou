/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.WronskianInverse.NormWronskMulDualWronsk
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFunction.StateIntegralAna
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricModular.EntryModular
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `th_sub_tau`

Quasi-periodicity of theta, and the theta quotient that relates the prefactors.

Archimedean step: T3 `th_sub_tau`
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

theorem th_sub_tau {τ : ℂ} (h : 0 < τ.im) (x : ℂ) : th (x - τ) τ = -e x * th x τ := by
  unfold th
  rw [e_sub, div_eq_inv_mul, jacobiTheta_div_q (e_ne_zero _) (e_ne_zero _) (norm_e_lt h)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
