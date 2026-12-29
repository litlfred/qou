/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.MixedDerivative

/-!
# The derivative of a flow

Let `φ` be the flow of a velocity field `V` that depends on time. The derivative of `φ` in a
direction `a` of space is carried by the derivative of `V`: `∂ₜ (∂ₐφ) = (DV)(∂ₐφ)`.

Archimedean step: T3 hasDerivAt_jacobian
-/

namespace QOU.FluidDynamics.FrozenVortex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The equation of variation along a flow. -/
theorem hasDerivAt_jacobian {I : Set ℝ} (hI : IsOpen I) {φ V : ℝ × E → E}
    (hφ : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 φ (t, y)) (hV : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ V (t, y))
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y))) {t : ℝ} (ht : t ∈ I)
    (x a : E) :
    HasDerivAt (fun s => fderiv ℝ φ (s, x) (0, a))
      (fderiv ℝ V (t, φ (t, x)) (0, fderiv ℝ φ (t, x) (0, a))) t := by
  have near : (fun z => fderiv ℝ φ z (1, 0)) =ᶠ[nhds (t, x)] fun z => V (z.1, φ z) :=
    (continuous_fst.continuousAt.eventually (hI.mem_nhds ht)).mono fun z hz => flow z.1 hz z.2
  have d : HasFDerivAt (fun z : ℝ × E => V (z.1, φ z)) _ (t, x) :=
    (hV t ht (φ (t, x))).hasFDerivAt.comp (t, x)
      (hasFDerivAt_fst.prodMk ((hφ t ht x).differentiableAt two_ne_zero).hasFDerivAt)
  have e := hasDerivAt_space (hφ t ht x) a
  rw [near.fderiv_eq, d.fderiv] at e
  exact e

end QOU.FluidDynamics.FrozenVortex
