import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.AeVelZero

/-!
# The linking integrals on the 3-sphere: `ae_frame`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `ae_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

section Curves

variable {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

include hγ hη hd

omit hd in
/-- Almost everywhere the velocities in `ℝ⁴` are the frame velocities. -/
lemma ae_frame : ∀ᵐ c ∂volume.restrict (Ioc 0 a ×ˢ Ioc 0 b), (c.1 ∈ Icc 0 a ∧ c.2 ∈ Icc 0 b) ∧
    frame (γ c.1).v (vel γ c.1) = deriv (fun s => (γ s).v) c.1 ∧ frame (η c.2).v (vel η c.2) = deriv (fun t => (η t).v) c.2 ∧
    ((η c.2).v = -(γ c.1).v → vel γ c.1 = 0) := by
  obtain ⟨B, hB⟩ := ae_reg_pair hγ.closed4 hη.closed4
  have tang : ∀ (δ : ℝ → S3) (s : ℝ), HasDerivAt (fun r => (δ r).v) (deriv (fun r => (δ r).v) s) s →
      frame (δ s).v (vel δ s) = deriv (fun r => (δ r).v) s := fun δ s h => by
    have h1 := hasDerivAt_dot4 h h
    simp only [dot4_v] at h1
    have h2 := h1.unique (hasDerivAt_const s 1)
    have h3 : dot4 (δ s).v (deriv (fun r => (δ r).v) s) = 0 := by
      have : dot4 (deriv (fun r => (δ r).v) s) (δ s).v = dot4 (δ s).v (deriv (fun r => (δ r).v) s) := by unfold dot4; ring
      linarith
    rw [vel, frame_comp (δ s).norm_v, ← dot4_eq, h3, zero_smul, sub_zero]
  filter_upwards [hB, ae_vel_zero hγ.closed4 hη.closed4] with c h1 h2
  exact ⟨h1.1, tang γ _ h1.2.1.1, tang η _ h1.2.1.2, fun h => by rw [vel, h2 h, map_zero]⟩

end Curves

end QOU.FluidDynamics.S3
