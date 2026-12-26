/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.StateIntegralSwap

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevRecip_symm`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `faddeevRecip_symm`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

theorem faddeevRecip_symm {τ y : ℂ} (h : τ.im ≠ 0) (hy : ¬ LatCone τ (-(1 + τ - y))) : faddeevRecip (y / τ) τ⁻¹ = faddeevRecip y τ := by
  have hs : τ ∈ slitPlane := Or.inr h
  have h0 := slitPlane_ne_zero hs
  unfold faddeevRecip
  rw [show 1 + τ⁻¹ - y / τ = (1 + τ - y) / τ by field_simp; ring, faddeevPhi_symm hs hy, show (1 + τ⁻¹) / 2 = (1 + τ) / 2 / τ by field_simp; ring,
    faddeevPhi_symm hs (half_cone h)]
  congr 2; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
