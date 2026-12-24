/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.ContinuousE

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_neg`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `e_neg`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem e_neg (x : ℂ) : e (-x) = (e x)⁻¹ := by
  unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [← exp_neg]; congr 1; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
