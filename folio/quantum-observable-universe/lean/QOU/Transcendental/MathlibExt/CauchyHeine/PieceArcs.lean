import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# The pieces on the arcs

One step of the chain in `FurtherSingularities.lean`.

Only the order of the factors changes.

Archimedean step: T3 piece_arcs
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- The first three pieces of the Borel transform are integrals over arcs. -/
theorem piece_arcs {r : ℝ} (L U D : ℂ → ℂ) (ζ : ℂ) :
    (∫ x in dom r 0, wt r L U D 0 x * ((node r 0 x)⁻¹ ^ 2 * exp (ζ * (node r 0 x)⁻¹)) =
      ∫ θ in (Real.pi / 2)..(3 * Real.pi / 2), L (r * exp (θ * I)) *
        ((r * exp (θ * I))⁻¹ ^ 2 * exp (ζ * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I)) ∧
    (∫ x in dom r 1, wt r L U D 1 x * ((node r 1 x)⁻¹ ^ 2 * exp (ζ * (node r 1 x)⁻¹)) =
      ∫ θ in (0 : ℝ)..(Real.pi / 2), U (r * exp (θ * I)) *
        ((r * exp (θ * I))⁻¹ ^ 2 * exp (ζ * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I)) ∧
    (∫ x in dom r 2, wt r L U D 2 x * ((node r 2 x)⁻¹ ^ 2 * exp (ζ * (node r 2 x)⁻¹)) =
      ∫ θ in (-(Real.pi / 2))..(0 : ℝ), D (r * exp (θ * I)) *
        ((r * exp (θ * I))⁻¹ ^ 2 * exp (ζ * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I)) := by
  have pi := Real.pi_pos
  refine ⟨?_, ?_, ?_⟩ <;>
  · rw [intervalIntegral.integral_of_le (by linarith)]
    exact integral_congr_ae (Eventually.of_forall fun θ => mul_right_comm _ _ _)

end Complex.CauchyHeine
