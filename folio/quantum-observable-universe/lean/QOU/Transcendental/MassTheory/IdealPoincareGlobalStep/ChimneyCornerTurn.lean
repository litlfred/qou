/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.ChordRotation

/-!
# The link triangle at the apex of a chimney has the dihedral angles as its angles

Milnor's chimney with apex `∞` and angles `α, β, γ` (positive, sum `π`) has its other three
vertices on the unit circle at `E₁ = e^{it}`, `E₂ = e^{i(t + 2γ)}`, `E₃ = e^{i(t + 2γ + 2α)}`.
Seen from the apex, they are the link triangle. At each corner, the side to the next corner
turned by the dihedral angle of the edge from the apex to that corner gives, up to a
positive factor, the side to the corner after:

* at `E₁`: `E₃ − E₁ = ρ e^{iα} (E₂ − E₁)` (edge `{0, 1}`, angle `α`);
* at `E₂`: `E₁ − E₂ = ρ e^{iβ} (E₃ − E₂)` (edge `{0, 2}`, angle `β`);
* at `E₃`: `E₂ − E₃ = ρ e^{iγ} (E₁ − E₃)` (edge `{0, 3}`, angle `γ`).

So the triangle `E₁ E₂ E₃` is positively oriented and its angles are `α, β, γ`. By the
double-transposition symmetry of the bracket ratio in `QOU.Core.CuspLinkTriangle.shadow_shape`,
the link triangle at any other vertex is the same statement for the opposite edge, which has
the same dihedral angle. Proof: `chord_rotation`, with the half arcs `γ + α`, `α + β`, `β + γ`
below `π`, so the sine ratios are positive.

Archimedean step: T3 chimney_corner_turn

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex is a Euclidean triangle with the
--   dihedral angles as its angles); [milnor1982] (the chimney)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex

/-- **The link triangle at the apex of a chimney turns by the dihedral angles.** At each of
the three corners, the side to the next corner is the side to the previous corner turned by
the dihedral angle (`α`, `β`, `γ`) and scaled by a positive factor. -/
theorem chimney_corner_turn (t α β γ : ℝ) (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ)
    (hs : α + β + γ = Real.pi) :
    (∃ ρ : ℝ, 0 < ρ ∧ Complex.exp (↑(t + 2 * γ + 2 * α) * I) - Complex.exp (↑t * I) =
        ρ * Complex.exp (↑α * I) * (Complex.exp (↑(t + 2 * γ) * I) - Complex.exp (↑t * I))) ∧
    (∃ ρ : ℝ, 0 < ρ ∧ Complex.exp (↑t * I) - Complex.exp (↑(t + 2 * γ) * I) =
        ρ * Complex.exp (↑β * I) *
          (Complex.exp (↑(t + 2 * γ + 2 * α) * I) - Complex.exp (↑(t + 2 * γ) * I))) ∧
    (∃ ρ : ℝ, 0 < ρ ∧ Complex.exp (↑(t + 2 * γ) * I) - Complex.exp (↑(t + 2 * γ + 2 * α) * I) =
        ρ * Complex.exp (↑γ * I) *
          (Complex.exp (↑t * I) - Complex.exp (↑(t + 2 * γ + 2 * α) * I))) := by
  have hpi : ∀ x : ℝ, Complex.exp (↑(x + 2 * Real.pi) * I) = Complex.exp (↑x * I) := by
    intro x
    have h2 : Complex.exp (2 * ↑Real.pi * I) = 1 := Complex.exp_two_pi_mul_I
    rw [show (↑(x + 2 * Real.pi) : ℂ) * I = ↑x * I + 2 * ↑Real.pi * I by push_cast; ring,
      Complex.exp_add, h2, mul_one]
  have conv : ∀ (A B C e : ℂ) (sb sc : ℝ), Real.sin sb ≠ 0 →
      (C - A) * (Real.sin sb : ℂ) = (B - A) * (Real.sin sc : ℂ) * e →
      C - A = ((Real.sin sc / Real.sin sb : ℝ) : ℂ) * e * (B - A) := by
    intro A B C e sb sc hb h
    have hb' : (Real.sin sb : ℂ) ≠ 0 := by exact_mod_cast hb
    rw [Complex.ofReal_div]
    field_simp
    linear_combination h
  have sp : ∀ x : ℝ, 0 < x → x < Real.pi → 0 < Real.sin x := fun x h1 h2 =>
    Real.sin_pos_of_pos_of_lt_pi h1 h2
  have h2 : ∀ x : ℝ, (2 : ℂ) * ↑(x / 2) * I = ↑x * I := fun x => by push_cast; ring
  refine ⟨⟨_, div_pos (sp (γ + α) (by linarith) (by linarith)) (sp γ hγ (by linarith)), ?_⟩,
    ⟨_, div_pos (sp (α + β) (by linarith) (by linarith)) (sp α hα (by linarith)), ?_⟩,
    ⟨_, div_pos (sp (β + γ) (by linarith) (by linarith)) (sp β hβ (by linarith)), ?_⟩⟩
  · refine conv _ _ _ _ _ _ (sp γ hγ (by linarith)).ne' ?_
    have h := chord_rotation (t / 2) ((t + 2 * γ) / 2) ((t + 2 * γ + 2 * α) / 2)
    rw [h2, h2, h2, show (t + 2 * γ) / 2 - t / 2 = γ by ring,
      show (t + 2 * γ + 2 * α) / 2 - t / 2 = γ + α by ring] at h
    rw [h]
    congr 2
    push_cast; ring_nf
  · refine conv _ _ _ _ _ _ (sp α hα (by linarith)).ne' ?_
    have h := chord_rotation ((t + 2 * γ) / 2) ((t + 2 * γ + 2 * α) / 2) ((t + 2 * Real.pi) / 2)
    rw [h2, h2, h2, hpi, show (t + 2 * γ + 2 * α) / 2 - (t + 2 * γ) / 2 = α by ring,
      show (t + 2 * Real.pi) / 2 - (t + 2 * γ) / 2 = α + β by linarith] at h
    rw [h]
    congr 2
    rw [← Complex.ofReal_sub, show (t + 2 * Real.pi) / 2 - (t + 2 * γ + 2 * α) / 2 = β by linarith]
  · refine conv _ _ _ _ _ _ (sp β hβ (by linarith)).ne' ?_
    have h := chord_rotation ((t + 2 * γ + 2 * α) / 2) ((t + 2 * Real.pi) / 2)
      ((t + 2 * γ + 2 * Real.pi) / 2)
    rw [h2, h2, h2, hpi, show t + 2 * γ + 2 * Real.pi = (t + 2 * γ) + 2 * Real.pi by ring, hpi,
      show (t + 2 * Real.pi) / 2 - (t + 2 * γ + 2 * α) / 2 = β by linarith,
      show ((t + 2 * γ) + 2 * Real.pi) / 2 - (t + 2 * γ + 2 * α) / 2 = β + γ by linarith] at h
    rw [h]
    congr 2
    rw [← Complex.ofReal_sub, show (t + 2 * γ + 2 * Real.pi) / 2 - (t + 2 * Real.pi) / 2 = γ by ring]

end QOU.Archimedean.IdealPoincareGlobalStep
