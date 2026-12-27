/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.FlowInjective

/-!
# Two particles never meet

The flow of a continuously differentiable velocity field is injective at every time. A simple
closed curve of particles therefore stays simple.

Archimedean step: T3 particles_distinct
-/

namespace QOU.FluidDynamics.FrozenVortex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- **The flow is injective at every time.** -/
theorem particles_distinct {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (h0 : (0 : ℝ) ∈ I)
    {φ V : ℝ × E → E} (hφ : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ φ (t, y))
    (hV : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 1 V (t, y)) (start : ∀ y, φ (0, y) = y)
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y)))
    {t : ℝ} (ht : t ∈ I) {x y : E} (h : φ (t, x) = φ (t, y)) : x = y := by
  have d : ∀ z, ∀ r ∈ I, HasDerivAt (fun r => φ (r, z)) (V (r, φ (r, z))) r := by
    intro z r hr
    have l : HasDerivAt (fun r : ℝ => (r, z)) ((1 : ℝ), (0 : E)) r :=
      (hasDerivAt_id r).prodMk (hasDerivAt_const r z)
    exact ((hφ r hr z).hasFDerivAt.comp_hasDerivAt r l).congr_deriv (flow r hr z)
  have := flow_injective hI hc hV (d x) (d y) h0 ht h
  rwa [start, start] at this

end QOU.FluidDynamics.FrozenVortex
