/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.HalfIn

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `not_cone_of_re`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `not_cone_of_re`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

theorem not_cone_of_re {τ y : ℂ} (h : τ ∈ slitPlane) (h0 : 0 < (y / sqrtBranch τ).re) : ¬ LatCone τ (-y) := by
  rintro ⟨m, n, hm⟩
  have h1 : ((-y) / sqrtBranch τ : ℂ).re = -(y / sqrtBranch τ).re := by rw [neg_div, neg_re]
  rw [hm, cone_div h, add_re, ← ofReal_natCast, ← ofReal_natCast, re_ofReal_mul, re_ofReal_mul] at h1
  have := sqrtBranch_re_pos h
  have := inv_sb_re_pos h
  have : 0 ≤ (m:ℝ) * ((sqrtBranch τ)⁻¹).re + n * (sqrtBranch τ).re := by positivity
  linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
