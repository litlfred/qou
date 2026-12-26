/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.ENeg

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `norm_e`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `norm_e`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem norm_e (x : ℂ) : ‖e x‖ = Real.exp (-(2 * Real.pi * x.im)) := by
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [norm_exp]; congr 1; simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
