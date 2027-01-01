import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ExistsPoint

/-!
# DeTurck–Gluck, Theorem 1: proof: `link_eq_link`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking`.

Archimedean step: T2 `link_eq_link`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open Set

namespace QOU.FluidDynamics.DeTurckGluck

/-- The linking number in `S³` does not depend on the point that is removed, and there is such a point. -/
theorem link_eq_link {a b : ℝ} {γ η : ℝ → S3} (hγ : S3.ClosedCurve a γ) (hη : S3.ClosedCurve b η)
    (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) :
    (∃ p : S3, (∀ s ∈ Icc 0 a, γ s ≠ p) ∧ ∀ t ∈ Icc 0 b, η t ≠ p) ∧
      ∀ p q : S3, (∀ s ∈ Icc 0 a, γ s ≠ p) → (∀ t ∈ Icc 0 b, η t ≠ p) → (∀ s ∈ Icc 0 a, γ s ≠ q) → (∀ t ∈ Icc 0 b, η t ≠ q) →
        S3.link p a b γ η = S3.link q a b γ η :=
  ⟨S3.exists_off_curves hγ hη, fun _ _ h1 h2 h3 h4 => (S3.link_parInt hγ hη hd h1 h2).trans (S3.link_parInt hγ hη hd h3 h4).symm⟩

end QOU.FluidDynamics.DeTurckGluck
