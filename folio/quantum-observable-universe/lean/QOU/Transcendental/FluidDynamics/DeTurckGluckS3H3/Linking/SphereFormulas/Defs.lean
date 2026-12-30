import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra

/-!
# The linking integrals on the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

section Curves

variable {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

/-- The mixed second derivative of `(π - α)²/2`, `α` the distance of the two points. -/
noncomputable def mixed (γ η : ℝ → S3) (c : ℝ × ℝ) : ℝ :=
  2 * quadInt₂ (dot4 (γ c.1).v (η c.2).v) *
      (dot4 (deriv (fun s => (γ s).v) c.1) (η c.2).v * dot4 (γ c.1).v (deriv (fun t => (η t).v) c.2)) +
    quadInt (dot4 (γ c.1).v (η c.2).v) * dot4 (deriv (fun s => (γ s).v) c.1) (deriv (fun t => (η t).v) c.2)

/-- The same before the integration over `ρ`, as a function of the points and the velocities. -/
noncomputable def mixedF (γ η : ℝ → S3) (m : (ℝ × ℝ × ℝ) × E4 × E4) : ℝ :=
  2 * (m.1.1 * (1 - m.1.1)) * (dot4 m.2.1 (η m.1.2.2).v * dot4 (γ m.1.2.1).v m.2.2) / quad (dot4 (γ m.1.2.1).v (η m.1.2.2).v) m.1.1 ^ 2 +
    dot4 m.2.1 m.2.2 / quad (dot4 (γ m.1.2.1).v (η m.1.2.2).v) m.1.1

end Curves

end QOU.FluidDynamics.S3
