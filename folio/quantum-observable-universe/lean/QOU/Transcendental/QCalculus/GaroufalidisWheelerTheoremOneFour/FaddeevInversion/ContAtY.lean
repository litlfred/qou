/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.NotConeOfRe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contAt_y`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `contAt_y`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem contAt_y {τ y : ℂ} (h : τ ∈ slitPlane) (hy : ¬ LatCone τ (-y)) : ContinuousAt (fun y => faddeevPhi y τ) y :=
  ContinuousAt.comp (f := fun y : ℂ => (y, τ)) (g := fun p : ℂ × ℂ => faddeevPhi p.1 p.2) (analyticAt_faddeevPhi h hy).continuousAt (by fun_prop)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
