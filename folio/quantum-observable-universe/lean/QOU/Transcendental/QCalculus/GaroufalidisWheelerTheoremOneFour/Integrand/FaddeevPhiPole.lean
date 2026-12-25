/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.FaddeevPhiNeZero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_pole`

The integrand of the state integral, with the reciprocals continued.

Archimedean step: T3 `faddeevPhi_pole`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem faddeevPhi_pole {τ y : ℂ} (h : τ ∈ slitPlane) (hy : LatCone τ (-y)) : faddeevPhi y τ = 0 := by
  obtain ⟨m, n, hm⟩ := hy
  refine extension_eq_zero_of_pole (sqrtBranch_re_pos h) (m := m) (n := n) ?_
  rw [div_mul_cancel₀ _ (sb_ne h), sqrtBranch_mul_self, ← hm, neg_neg]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
