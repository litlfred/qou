import QOU.Transcendental.MathlibExt.CompactSurface.FunctionField.TranscendentalOfPole

/-!
# The field of meromorphic functions is finite over `ℂ(x)`: `exists_one_pole`

One step towards `exists_functionField`; see `FunctionField.lean`.

Archimedean step: T3 exists_one_pole
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- A function with exactly one pole exists at every point. -/
theorem exists_one_pole (P : X) : ∃ (d : ℕ) (f : Mero X), 1 ≤ d ∧ f ∈ poleSpace P d ∧
    ord P f = -(d : ℤ) := by
  obtain ⟨N, hN⟩ := (finite_gaps P).bddAbove
  obtain ⟨F, h1, h2⟩ : ∃ F : Mero X, (∀ x, x ≠ P → 0 ≤ ord x F) ∧
      ord P F = -(((N + 1 : ℕ) : ℤ) + 1) := by
    by_contra h
    exact absurd (hN h) (by omega)
  exact ⟨N + 2, F, by omega, ⟨fun x hx => .inr (h1 x hx), .inr (by rw [h2]; push_cast; omega)⟩,
    by rw [h2]; push_cast; ring⟩

end CompactSurface
