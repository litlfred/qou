/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevSymmetry.InvSbRePos

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cone_div`

The symmetry of the quantum dilogarithm that exchanges the periods `1` and `τ`.

Archimedean step: T3 `cone_div`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem cone_div {τ : ℂ} (h : τ ∈ slitPlane) (m n : ℕ) :
    ((m + n * τ) / sqrtBranch τ : ℂ) = m * (sqrtBranch τ)⁻¹ + n * sqrtBranch τ := by
  have hb0 := sb_ne h
  nth_rw 1 [← sqrtBranch_mul_self τ]; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
