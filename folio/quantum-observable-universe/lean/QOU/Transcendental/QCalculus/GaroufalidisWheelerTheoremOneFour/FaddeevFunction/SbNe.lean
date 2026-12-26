/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.MathlibExt.FaddeevIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAddInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripValueEq
import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.PochInfEqZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometric

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `sb_ne`

Faddeev's quantum dilogarithm in the variables `y`, `τ`, with quasi-periods `1` and `τ`.

Archimedean step: T3 `sb_ne`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

/-- Faddeev's quantum dilogarithm in the variable `y`, with quasi-periods `1` and `τ`. -/
noncomputable def faddeevPhi (y τ : ℂ) : ℂ := extension (sqrtBranch τ) (y / sqrtBranch τ)

theorem sb_ne {τ : ℂ} (h : τ ∈ slitPlane) : sqrtBranch τ ≠ 0 := by
  intro h0; have := sqrtBranch_re_pos h; rw [h0] at this; simp at this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
