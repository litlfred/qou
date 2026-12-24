/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.IntegrandDecay.Decay
import QOU.Transcendental.MathlibExt.OsgoodLemma.DifferentiableAtIntegralOfDominated

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `topOK_of_near`

The state integral along a line, and its analyticity in the parameters.

Archimedean step: T3 `topOK_of_near`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

theorem topOK_of_near {τ y : ℂ} (h : τ ∈ slitPlane) (h1 : ¬ LatCone τ (-y)) (h2 : ¬ LatCone τ (-(1 + τ - y)))
    (h3 : ‖faddeevPhi y τ - 1‖ ≤ 1 / 2) : TopOK τ y := by
  refine ⟨h1, h2, ?_, ?_⟩
  · have := norm_le_norm_add_norm_sub' (faddeevPhi y τ) 1; rw [norm_one] at this; linarith
  · rw [← inv_faddeevPhi h h1 h2, norm_inv]
    have := norm_sub_norm_le (1:ℂ) (1 - faddeevPhi y τ)
    rw [norm_one, sub_sub_cancel, norm_sub_rev] at this
    exact (inv_anti₀ (by norm_num) (show (1/2:ℝ) ≤ _ by linarith)).trans (by norm_num)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
