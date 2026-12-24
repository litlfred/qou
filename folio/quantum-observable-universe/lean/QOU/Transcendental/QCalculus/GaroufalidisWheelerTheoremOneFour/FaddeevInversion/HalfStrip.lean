/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.InversionUpper

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `half_strip`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `half_strip`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem half_strip {τ : ℂ} (h : τ ∈ slitPlane) : ((1 + τ) / 2 / sqrtBranch τ : ℂ) = (sqrtBranch τ + (sqrtBranch τ)⁻¹) / 2 := by
  have hb0 := sb_ne h
  nth_rw 1 [← sqrtBranch_mul_self τ]; field_simp; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
