/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles
import MathlibExt.Rado.Marks

/-!
# Cutting a round circle into arcs at marked points: `continuous_turn`

One step of `QOU.Transcendental.MathlibExt.Rado.CircleSegments`.

Archimedean step: T3 `continuous_turn`
-/

namespace MathlibExt.Rado

open Set Complex

namespace Arcs

/-- The point at turn `u` of the circle of radius `ρ` about `c`. -/
noncomputable def turn (c : ℂ) (ρ : ℝ) (u : ℝ) : ℂ := circ c ρ (2 * Real.pi * u)

theorem continuous_turn (c : ℂ) (ρ : ℝ) : Continuous (turn c ρ) :=
  (continuous_circ c ρ).comp (continuous_const.mul continuous_id)

end Arcs

end MathlibExt.Rado
