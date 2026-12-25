/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevFunction.FaddeevPhiEqDiv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsLineBelow
import QOU.Transcendental.MathlibExt.QPochhammerTheta.Reflection
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.PochInfNeZeroOf
import Mathlib.Analysis.Normed.Module.Connected

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inv_sb_re_pos`

The symmetry of the quantum dilogarithm that exchanges the periods `1` and `τ`.

Archimedean step: T3 `inv_sb_re_pos`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem inv_sb_re_pos {τ : ℂ} (h : τ ∈ slitPlane) : 0 < ((sqrtBranch τ)⁻¹).re := by
  have h1 := sqrtBranch_re_pos h
  rw [inv_re]; have := normSq_pos.2 (sb_ne h); positivity

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
