/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.

# The colour triple has no weights in the Lorentzian plane of the existence model

The existence model of a quantum observable universe (`QOU.QFaithfulWitness`, `CartanCat R u`)
grades objects by `ℤ × ℤ` with the form `B(a, b) = a₁b₁ - a₂b₂`. A colour triple built there as
`V` is built (three weight lines, constant twist `B(wᵢ, wᵢ) = s`, crossing exponent
`B(w₁, w₂) = b`, weights summing to zero so that `Λ³W` sits in weight zero) must be
trivial: `s = b = 0`. The Gram matrix of `w₁, w₂` would be `[[s, b], [b, s]]` with `s = -2b`,
of determinant `3b² ≥ 0`, while every Gram matrix in the Lorentzian plane has determinant
`-(x₁y₂ - x₂y₁)² ≤ 0`. So `W` needs a larger weight lattice than the one `V` lives in.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

namespace QOU.PreTranscription.T2ColourWeightsNotInLorentzPlane

/-- The Lorentzian form of the existence model's weight lattice. -/
def B (a b : ℤ × ℤ) : ℤ := a.1 * b.1 - a.2 * b.2

/-- Coordinates: `w₁ = (x₁, y₁)`, `w₂ = (x₂, y₂)`, `w₃ = -(w₁ + w₂)`. -/
theorem no_colour_triple (x₁ y₁ x₂ y₂ s b : ℤ)
    (h₁ : B (x₁, y₁) (x₁, y₁) = s) (h₂ : B (x₂, y₂) (x₂, y₂) = s)
    (h₃ : B (-x₁ - x₂, -y₁ - y₂) (-x₁ - x₂, -y₁ - y₂) = s)
    (h₁₂ : B (x₁, y₁) (x₂, y₂) = b) :
    s = 0 ∧ b = 0 := by
  simp only [B] at *
  have hs : s = -2 * b := by linarith
  have hg : s * s - b * b = -(x₁ * y₂ - x₂ * y₁) ^ 2 := by
    rw [← h₁, ← h₁₂]
    have : x₁ * x₁ - y₁ * y₁ = x₂ * x₂ - y₂ * y₂ := by linarith
    linear_combination (x₁ * x₁ - y₁ * y₁) * this - (0 : ℤ) * h₃
  have hb : b = 0 := by nlinarith [sq_nonneg (x₁ * y₂ - x₂ * y₁), sq_nonneg b]
  exact ⟨by rw [hs, hb]; ring, hb⟩

end QOU.PreTranscription.T2ColourWeightsNotInLorentzPlane
