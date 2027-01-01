import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.AeFrame

/-!
# The linking integrals on the 3-sphere: `link_parInt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `link_parInt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

section Curves

variable {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

include hγ hη hd

variable {p : S3} (hpγ : ∀ s ∈ Icc 0 a, γ s ≠ p) (hpη : ∀ t ∈ Icc 0 b, η t ≠ p)

include hpγ hpη

/-- **The linking integral on `S³` with parallel transport.** -/
theorem link_parInt : link p a b γ η = 1 / (4 * π ^ 2) * parInt (fun α => (π - α) * (sin α)⁻¹) a b γ η := by
  have h1 : parInt (fun α => (π - α) * (sin α)⁻¹) a b γ η = 2 * (2 * π ^ 2 * link p a b γ η) := by
    rw [link_eq hγ hη hd hpγ hpη, parInt, ← integral_const_mul]
    refine integral_congr_ae ?_
    filter_upwards [ae_frame hγ hη] with c hc
    obtain ⟨⟨hs, ht⟩, e1, e2, e3⟩ := hc
    rw [coneK_eq, ← e1, ← e2]
    by_cases h : (η c.2).v = -(γ c.1).v
    · rw [e3 h, map_zero, map_zero]; simp [triple, det4]
    · exact parIntegrand_eq (hd _ hs _ ht) h _ _
  rw [h1]
  field_simp
  ring

end Curves

end QOU.FluidDynamics.S3
