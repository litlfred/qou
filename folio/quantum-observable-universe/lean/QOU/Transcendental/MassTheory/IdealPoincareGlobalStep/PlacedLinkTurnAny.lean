/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTiles
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkTurns

/-!
# Every corner of every link triangle of a placed chimney turns by its dihedral angle

For the vertex vectors `W` of a placed chimney and any vertex `m` and corner `z ≠ m`, write
`(x, y) = linkEdge m z` (so `x, y, z` run round the link of `m` in its positive order). Then
the link of `m` turns at `x`, from `y` to `z`, by `ρ e^{iθ}` with `ρ > 0` and `θ` the
dihedral angle of the edge `{m, x}`, read off as the label of the opposite edge `{y, z}`
(`QOU.Core.IdealGluingCombinatorics.edgeLabel`: `0 ↦ α`, `1 ↦ β`, `2 ↦ γ`).

The twelve cases come from the three turns at the apex (`placed_link_turns`) and the double
transpositions `Turn.swap_ma`, `Turn.swap_mb`.

Archimedean step: T3 placed_link_turn_any

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex; dihedral angles at the corners)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTurn
open QOU.Core.CuspLinkTiles QOU.Core.IdealGluingCombinatorics

/-- **Every corner of every link triangle turns by the dihedral angle of its edge.** -/
theorem placed_link_turn_any (g : SL2C) (t α β γ : ℝ) (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ)
    (hs : α + β + γ = Real.pi) (κ : Fin 4 → ℂ) :
    let E : ℝ → ℂ × ℂ := fun θ => (Complex.exp (↑θ * I), 1)
    let W : Fin 4 → ℂ × ℂ := ![κ 0 • linSL g (1, 0), κ 1 • linSL g (E t),
      κ 2 • linSL g (E (t + 2 * γ)), κ 3 • linSL g (E (t + 2 * γ + 2 * α))]
    ∀ m z : Fin 4, z ≠ m → ∃ ρ : ℝ, 0 < ρ ∧
      Turn (ρ * Complex.exp (↑(![α, β, γ] (edgeLabel (linkEdge m z).2 z)) * I))
        (W m) (W (linkEdge m z).1) (W (linkEdge m z).2) (W z) := by
  intro E W m z hz
  obtain ⟨⟨ρ₁, h₁, T₁⟩, ⟨ρ₂, h₂, T₂⟩, ⟨ρ₃, h₃, T₃⟩⟩ := placed_link_turns g t α β γ hα hβ hγ hs κ
  fin_cases m <;> fin_cases z <;> simp at hz
  · exact ⟨ρ₂, h₂, T₂⟩
  · exact ⟨ρ₃, h₃, T₃⟩
  · exact ⟨ρ₁, h₁, T₁⟩
  · exact ⟨ρ₂, h₂, T₂.swap_ma.swap_mb⟩
  · exact ⟨ρ₁, h₁, T₁.swap_ma⟩
  · exact ⟨ρ₃, h₃, T₃.swap_mb⟩
  · exact ⟨ρ₃, h₃, T₃.swap_ma.swap_mb⟩
  · exact ⟨ρ₁, h₁, T₁.swap_mb⟩
  · exact ⟨ρ₂, h₂, T₂.swap_ma⟩
  · exact ⟨ρ₁, h₁, T₁.swap_ma.swap_mb⟩
  · exact ⟨ρ₃, h₃, T₃.swap_ma⟩
  · exact ⟨ρ₂, h₂, T₂.swap_mb⟩

end QOU.Archimedean.IdealPoincareGlobalStep
