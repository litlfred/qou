/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.FluidDynamics.StraightVortexPair.SeparationConst
import QOU.Transcendental.FluidDynamics.StraightVortexPair.NotSqrtDecay
import QOU.Transcendental.FluidDynamics.StraightVortexPair.NotIntegrableOfRate

/-!
# The straight anti-parallel vortex pair, in one statement

Archimedean step: T3 `straight_vortex_pair` (the three steps of this folder together)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.StraightVortexPair

open Set MeasureTheory

/-- **A straight anti-parallel pair does not collide, and a lower bound `c / (T - t)` on the
vorticity makes its time integral diverge.** -/
theorem straight_vortex_pair {T : ℝ} (hT : 0 < T) :
    (∀ (Γ : ℝ) (f : ℝ → ℝ) (x y : ℝ → ℝ × ℝ),
      (∀ t ∈ Ico 0 T, HasDerivAt x (induced (-Γ) f (x t) (y t)) t) →
      (∀ t ∈ Ico 0 T, HasDerivAt y (induced Γ f (y t) (x t)) t) →
      ∀ t ∈ Ico 0 T, x t - y t = x 0 - y 0) ∧
    (∀ d₀ c : ℝ, 0 < d₀ → ¬ ∀ t ∈ Ico 0 T, d₀ ≤ c * Real.sqrt (T - t)) ∧
    ∀ (ω : ℝ → ℝ) (c : ℝ), 0 < c → (∀ t ∈ Ico 0 T, c / (T - t) ≤ ω t) →
      ¬ IntegrableOn ω (Ico 0 T) :=
  ⟨fun _ _ _ _ hx hy _ ht => separation_const hx hy ht, fun _ _ hd => not_sqrt_decay hd hT,
    fun _ _ hc h => not_integrable_of_rate hc hT h⟩

end QOU.FluidDynamics.StraightVortexPair
