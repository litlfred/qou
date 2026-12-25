/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevSymmetry.IsPreconnectedComplCountable

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `sb_inv`

The symmetry of the quantum dilogarithm that exchanges the periods `1` and `τ`.

Archimedean step: T3 `sb_inv`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem sb_inv {τ : ℂ} (h : τ ∈ slitPlane) : sqrtBranch τ⁻¹ = (sqrtBranch τ)⁻¹ := by
  unfold sqrtBranch; exact inv_cpow _ _ (mem_slitPlane_iff_arg.1 h).1

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
