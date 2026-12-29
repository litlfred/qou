/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.CircleSegments.TurnEqIff

/-!
# Cutting a round circle into arcs at marked points: `turn_add_int`

One step of `QOU.Transcendental.MathlibExt.Rado.CircleSegments`.

Archimedean step: T3 `turn_add_int`
-/

namespace MathlibExt.Rado

open Set Complex

namespace Arcs

theorem turn_add_int (c : ℂ) (ρ : ℝ) (u : ℝ) (m : ℤ) : turn c ρ (u + m) = turn c ρ u := by
  by_cases hρ : ρ = 0
  · simp [turn, circ, hρ]
  · exact (turn_eq_iff hρ).2 ⟨m, rfl⟩

end Arcs

end MathlibExt.Rado
