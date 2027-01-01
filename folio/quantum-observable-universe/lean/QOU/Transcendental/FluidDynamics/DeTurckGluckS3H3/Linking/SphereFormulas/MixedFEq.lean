import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.QuadNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.Dot4LtOne

/-!
# The linking integrals on the 3-sphere: `mixedF_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `mixedF_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

section Curves

variable {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

include hγ hη hd

omit hγ hη in
lemma mixedF_eq {c : ℝ × ℝ} (hc : c.1 ∈ Icc 0 a ∧ c.2 ∈ Icc 0 b) :
    ∫ ρ in (0 : ℝ)..1, mixedF γ η ((ρ, c), deriv (fun s => (γ s).v) c.1, deriv (fun t => (η t).v) c.2) = mixed γ η c := by
  have hq : ∀ ρ ∈ uIcc (0 : ℝ) 1, quad (dot4 (γ c.1).v (η c.2).v) ρ ≠ 0 := fun ρ hρ =>
    quad_ne (dot4_lt_one (hd _ hc.1 _ hc.2)) (by rwa [uIcc_of_le zero_le_one] at hρ)
  have cq : ContinuousOn (quad (dot4 (γ c.1).v (η c.2).v)) (uIcc 0 1) := by unfold quad; fun_prop
  have e : ∀ ρ, mixedF γ η ((ρ, c), deriv (fun s => (γ s).v) c.1, deriv (fun t => (η t).v) c.2) =
      ρ * (1 - ρ) / quad (dot4 (γ c.1).v (η c.2).v) ρ ^ 2 *
          (2 * (dot4 (deriv (fun s => (γ s).v) c.1) (η c.2).v * dot4 (γ c.1).v (deriv (fun t => (η t).v) c.2))) +
        (quad (dot4 (γ c.1).v (η c.2).v) ρ)⁻¹ * dot4 (deriv (fun s => (γ s).v) c.1) (deriv (fun t => (η t).v) c.2) := fun ρ => by
    simp only [mixedF]; ring
  simp only [e]
  rw [intervalIntegral.integral_add, intervalIntegral.integral_mul_const, intervalIntegral.integral_mul_const, mixed, quadInt, quadInt₂]
  · ring
  · exact (ContinuousOn.mul (ContinuousOn.div (by fun_prop) (cq.pow 2) fun ρ hρ => pow_ne_zero 2 (hq ρ hρ)) continuousOn_const).intervalIntegrable
  · exact (ContinuousOn.mul (cq.inv₀ hq) continuousOn_const).intervalIntegrable

end Curves

end QOU.FluidDynamics.S3
