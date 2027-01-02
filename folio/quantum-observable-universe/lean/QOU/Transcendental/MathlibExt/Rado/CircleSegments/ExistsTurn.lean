/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.CircleSegments.TurnMemSphere

/-!
# Cutting a round circle into arcs at marked points: `exists_turn`

One step of `QOU.Transcendental.MathlibExt.Rado.CircleSegments`.

Archimedean step: T3 `exists_turn`
-/

namespace MathlibExt.Rado

open Set Complex

namespace Arcs

/-- Every point of the circle is at some turn in `[a, a + 1)`. -/
theorem exists_turn (c : ℂ) (ρ : ℝ) (a : ℝ) {z : ℂ} (hz : z ∈ Metric.sphere c ρ) :
    ∃ u ∈ Ico a (a + 1), turn c ρ u = z := by
  obtain ⟨θ, -, rfl⟩ := sphere_subset_circ_image c ρ hz
  set u₀ := θ / (2 * Real.pi)
  have hu₀ : turn c ρ u₀ = circ c ρ θ := by
    simp only [turn, u₀]; congr 1; field_simp
  refine ⟨u₀ - ⌊u₀ - a⌋, ⟨?_, ?_⟩, ?_⟩
  · linarith [Int.floor_le (u₀ - a)]
  · linarith [Int.lt_floor_add_one (u₀ - a)]
  · rw [← hu₀, sub_eq_add_neg, ← Int.cast_neg, turn_add_int]

end Arcs

end MathlibExt.Rado
