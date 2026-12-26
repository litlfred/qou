import QOU.FluidDynamics.BackwardDSS
import Mathlib.Analysis.Normed.Module.Basic

/-!
# Definitions for `QOU.Transcendental.FluidDynamics.DSSSingularSet`

The singular set and the scale-critical bound. Backward discrete self-similarity is defined in
`QOU.FluidDynamics.BackwardDSS`.
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F]

/-- The singular set of `u` up to time `T`: the points `(t, x)`, `t ≤ T`, near which `u` is not
bounded on times before `T`. -/
def singularSet (u : ℝ → E → F) (T : ℝ) : Set (ℝ × E) :=
  {p | p.1 ≤ T ∧ ¬ ∃ C : ℝ, ∀ᶠ z in 𝓝[{z : ℝ × E | z.1 < T}] p, ‖u z.1 z.2‖ ≤ C}

/-- The scale-critical bound `(|y|² + (T - t)) |u(t, x₀ + y)|² ≤ C`. In Leray variables it says
`(1 + |y|²) |V(y, s)|² ≤ C` (`profile_bound_eq`), that is `|V| = O(|y|⁻¹)`. -/
def ScaleCriticalBound (u : ℝ → E → F) (T : ℝ) (x₀ : E) : Prop :=
  ∃ C : ℝ, ∀ t < T, ∀ y : E, (‖y‖ ^ 2 + (T - t)) * ‖u t (x₀ + y)‖ ^ 2 ≤ C

end QOU.FluidDynamics.DSSSingularSet
