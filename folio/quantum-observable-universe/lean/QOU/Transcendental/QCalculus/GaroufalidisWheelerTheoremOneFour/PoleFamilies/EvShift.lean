/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleFamilies.ContinuousLatLevel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ev_shift`

The poles of the integrand, for generic lower parameters.

Archimedean step: T3 `ev_shift`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem ev_shift {τ : ℂ} (h : τ.im ≠ 0) (a b : ℂ) : ∀ᶠ y in 𝓝[≠] a, ¬ LatCone τ (y + b) := by
  have := punctured_sub a b 1 one_ne_zero
  filter_upwards [this.eventually (not_cone_punctured h _)] with y hy
  rwa [one_mul, add_comm] at hy

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
