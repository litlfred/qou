/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.ExistsOfMemRealization

/-!
# From a cell structure to a triangulation: `exists_G`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `exists_G`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

variable [Nonempty X]

/-- The cells that reach the coordinates `x` all give the same point. -/
theorem exists_G (x : C.V → ℝ) :
    ∃ y, ∀ f z, ‖z‖ ≤ 1 → C.push f (Fan.ψ (C.m f) z) = x → C.Φ f z = y := by
  by_cases h : ∃ f z, ‖z‖ ≤ 1 ∧ C.push f (Fan.ψ (C.m f) z) = x
  · obtain ⟨f, z, hz, rfl⟩ := h
    exact ⟨C.Φ f z, fun g w hw he => C.Φ_eq_of_push_eq hw hz he⟩
  · obtain ⟨y⟩ := ‹Nonempty X›
    exact ⟨y, fun f z hz he => absurd ⟨f, z, hz, he⟩ h⟩

end CellStructure

end MathlibExt.Rado
