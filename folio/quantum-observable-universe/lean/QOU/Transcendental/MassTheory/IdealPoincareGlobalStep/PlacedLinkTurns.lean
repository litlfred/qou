/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTurn
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.ChimneyCornerTurn

/-!
# The link triangles of a placed chimney turn by the dihedral angles

Place Milnor's chimney by `g ∈ SL(2, ℂ)`: its vertices are the lines of
`u₀ = g (1, 0)` and `u_k = g (e^{iθ_k}, 1)`, `θ = t, t + 2γ, t + 2γ + 2α`, and any nonzero
multiples `W_k = κ_k u_k` of them. Then the link of the vertex `0` turns at the three other
vertices by `ρ e^{iα}`, `ρ e^{iβ}`, `ρ e^{iγ}` with `ρ > 0`, in the sense of
`QOU.Core.CuspLinkTurn.Turn`:

  `Turn (ρ₁ e^{iα}) W₀ W₁ W₂ W₃`, `Turn (ρ₂ e^{iβ}) W₀ W₂ W₃ W₁`, `Turn (ρ₃ e^{iγ}) W₀ W₃ W₁ W₂`.

By `Turn.swap_ma` and `Turn.swap_mb` this gives all twelve corners of the four link
triangles: the corner of the link of `m` at `a` turns by the dihedral angle of the edge
`{m, a}`. The proof moves the vectors back by `g⁻¹` and drops the scalars (`Turn.linSL`,
`Turn.smul`); there the brackets are `[u₀, u_k] = 1` and `[u_c, u_a] = E_c − E_a`, and the
claim is `chimney_corner_turn`.

Archimedean step: T3 placed_link_turns

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex; dihedral angles at the corners)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTurn
open QOU.Core.CuspLinkTriangle

/-- **The link of the apex of a placed chimney turns by the dihedral angles.** -/
theorem placed_link_turns (g : SL2C) (t α β γ : ℝ) (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ)
    (hs : α + β + γ = Real.pi) (κ : Fin 4 → ℂ) :
    let E : ℝ → ℂ × ℂ := fun θ => (Complex.exp (↑θ * I), 1)
    let W : Fin 4 → ℂ × ℂ := ![κ 0 • linSL g (1, 0), κ 1 • linSL g (E t),
      κ 2 • linSL g (E (t + 2 * γ)), κ 3 • linSL g (E (t + 2 * γ + 2 * α))]
    (∃ ρ : ℝ, 0 < ρ ∧ Turn (ρ * Complex.exp (↑α * I)) (W 0) (W 1) (W 2) (W 3)) ∧
    (∃ ρ : ℝ, 0 < ρ ∧ Turn (ρ * Complex.exp (↑β * I)) (W 0) (W 2) (W 3) (W 1)) ∧
    (∃ ρ : ℝ, 0 < ρ ∧ Turn (ρ * Complex.exp (↑γ * I)) (W 0) (W 3) (W 1) (W 2)) := by
  intro E W
  obtain ⟨⟨ρ₁, h₁, e₁⟩, ⟨ρ₂, h₂, e₂⟩, ⟨ρ₃, h₃, e₃⟩⟩ := chimney_corner_turn t α β γ hα hβ hγ hs
  have base : ∀ (K : ℂ) (x y z : ℝ), Complex.exp (↑z * I) - Complex.exp (↑x * I) =
      K * (Complex.exp (↑y * I) - Complex.exp (↑x * I)) →
      ∀ (ka kb kc : ℂ), Turn K (κ 0 • linSL g (1, 0)) (ka • linSL g (E x))
        (kb • linSL g (E y)) (kc • linSL g (E z)) := by
    intro K x y z hK ka kb kc
    have h0 : Turn K (1, 0) (E x) (E y) (E z) := by
      unfold Turn vdet
      simp only [E]
      linear_combination hK
    exact (h0.linSL g).smul _ _ _ _
  exact ⟨⟨ρ₁, h₁, base _ _ _ _ e₁ _ _ _⟩,
    ⟨ρ₂, h₂, base _ _ _ _ e₂ _ _ _⟩,
    ⟨ρ₃, h₃, base _ _ _ _ e₃ _ _ _⟩⟩

end QOU.Archimedean.IdealPoincareGlobalStep
