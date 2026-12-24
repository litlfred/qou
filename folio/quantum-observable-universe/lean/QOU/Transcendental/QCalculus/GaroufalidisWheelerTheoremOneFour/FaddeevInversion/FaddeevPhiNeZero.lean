/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.Inversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_ne_zero`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `faddeevPhi_ne_zero`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

/-- The only zeros are at `1 + τ + m + nτ`. -/
theorem faddeevPhi_ne_zero {τ y : ℂ} (h : τ ∈ slitPlane) (h1 : ¬ LatCone τ (-y)) (h2 : ¬ LatCone τ (-(1 + τ - y))) : faddeevPhi y τ ≠ 0 := by
  intro h0
  have := inversion h h1 h2
  rw [h0, zero_mul] at this
  exact mul_ne_zero (pow_ne_zero 2 (faddeevPhi_strip_ne_zero h (half_in h).1 (half_in h).2)) (e_ne_zero _) this.symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
