/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.HalfStrip

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_strip_ne_zero`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `faddeevPhi_strip_ne_zero`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem faddeevPhi_strip_ne_zero {τ y : ℂ} (h : τ ∈ slitPlane) (h0 : 0 < (y / sqrtBranch τ).re)
    (h1 : (y / sqrtBranch τ).re < (sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re) : faddeevPhi y τ ≠ 0 := by
  unfold faddeevPhi
  rw [extension_strip (sqrtBranch_re_pos h) h0 h1]
  unfold stripValue expNegIntegral
  exact exp_ne_zero _

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
