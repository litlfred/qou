/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.FaddeevPhiStripNeZero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `half_in`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `half_in`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem half_in {τ : ℂ} (h : τ ∈ slitPlane) : 0 < ((1 + τ) / 2 / sqrtBranch τ).re ∧
    ((1 + τ) / 2 / sqrtBranch τ).re < (sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re := by
  have h1 := sqrtBranch_re_pos h
  have h2 := inv_sb_re_pos h
  have : ((1 + τ) / 2 / sqrtBranch τ).re = ((sqrtBranch τ).re + ((sqrtBranch τ)⁻¹).re) / 2 := by
    rw [half_strip h]; simp
  rw [this]; constructor <;> linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
