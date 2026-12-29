/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.CircleSegments.TurnAddInt

/-!
# Cutting a round circle into arcs at marked points: `turn_mem_sphere`

One step of `QOU.Transcendental.MathlibExt.Rado.CircleSegments`.

Archimedean step: T3 `turn_mem_sphere`
-/

namespace MathlibExt.Rado

open Set Complex

namespace Arcs

theorem turn_mem_sphere (c : ℂ) {ρ : ℝ} (hρ : 0 ≤ ρ) (u : ℝ) : turn c ρ u ∈ Metric.sphere c ρ :=
  circ_mem_sphere c hρ _

end Arcs

end MathlibExt.Rado
