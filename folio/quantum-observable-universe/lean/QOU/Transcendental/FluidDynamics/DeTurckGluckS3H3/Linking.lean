import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ExistsPoint

/-!
# DeTurck–Gluck, Theorem 1: proof

`linkingIntegrals` proves the three linking integrals.

**`S³`.** A cone over the first curve is a surface in `ℝ⁴`; its linking integral with the second curve, the integral of the angular form of
`ℝ⁴`, does not change when the cone is deformed off the second curve (`Linking.DeformationInvariance`, Stokes' theorem). With the vertex
at the origin it is the integral with parallel transport (`Linking.SphereAlgebra`); with the vertex at `p`, after a further
deformation, it is Gauss's integral of the stereographic images (`Linking.LinkEq`). The integrand with left translation differs by a mixed
second derivative (`Linking.SphereFormulas`).

**`H³`.** The integrand differs from Gauss's integrand by explicit derivatives along the two curves (`Linking.HalfSpaceForm`).

Archimedean step: T2 the linking integrals of DeTurck and Gluck

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open Set

namespace QOU.FluidDynamics.DeTurckGluck

/-- **DeTurck–Gluck, Theorem 1.**

Cited result: 0406276v1#theorem:1 -/
theorem linkingIntegrals : LinkingIntegrals :=
  ⟨fun _ _ _ _ hγ hη hd _ h1 h2 => ⟨S3.link_leftInt hγ hη hd h1 h2, S3.link_parInt hγ hη hd h1 h2⟩,
    fun _ _ _ _ hγ hη hd => H3.link_parInt hγ hη hd⟩

/-- The linking number in `S³` does not depend on the point that is removed, and there is such a point. -/
theorem link_eq_link {a b : ℝ} {γ η : ℝ → S3} (hγ : S3.ClosedCurve a γ) (hη : S3.ClosedCurve b η)
    (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) :
    (∃ p : S3, (∀ s ∈ Icc 0 a, γ s ≠ p) ∧ ∀ t ∈ Icc 0 b, η t ≠ p) ∧
      ∀ p q : S3, (∀ s ∈ Icc 0 a, γ s ≠ p) → (∀ t ∈ Icc 0 b, η t ≠ p) → (∀ s ∈ Icc 0 a, γ s ≠ q) → (∀ t ∈ Icc 0 b, η t ≠ q) →
        S3.link p a b γ η = S3.link q a b γ η :=
  ⟨S3.exists_off_curves hγ hη, fun _ _ h1 h2 h3 h4 => (S3.link_parInt hγ hη hd h1 h2).trans (S3.link_parInt hγ hη hd h3 h4).symm⟩

end QOU.FluidDynamics.DeTurckGluck
