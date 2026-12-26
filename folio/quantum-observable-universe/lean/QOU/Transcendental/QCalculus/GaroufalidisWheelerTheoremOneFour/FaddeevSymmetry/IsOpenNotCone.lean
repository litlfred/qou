/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevSymmetry.EventuallyNotCone

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `isOpen_not_cone`

The symmetry of the quantum dilogarithm that exchanges the periods `1` and `τ`.

Archimedean step: T3 `isOpen_not_cone`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem isOpen_not_cone {τ : ℂ} (h : τ ∈ slitPlane) : IsOpen {y | ¬ LatCone τ y} :=
  isOpen_iff_mem_nhds.2 fun y hy =>
    by
    have : ContinuousAt (fun y : ℂ => (y, τ)) y := by fun_prop
    exact this.eventually (eventually_not_cone h hy)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
