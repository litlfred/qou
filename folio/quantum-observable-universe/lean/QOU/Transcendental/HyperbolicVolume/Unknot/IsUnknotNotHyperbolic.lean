import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd

/-!
# Unlinks are not hyperbolic: `IsUnknot.not_hyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Unknot`.

Archimedean step: T3 `IsUnknot.not_hyperbolic`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics _root_.MathlibExt

namespace QOU.HyperbolicVolume

/-- The unit sphere of `ℂ²`. -/
abbrev S3 := Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1

/-- **The unknot**: a homeomorphism of `S³` carries the set to a great circle. -/
def IsUnknot (L : Set S3) : Prop := ∃ φ : S3 ≃ₜ S3, φ '' L = CircleComplement.greatCircle

/-- **The complement of the unknot has no complete hyperbolic structure of finite volume.** -/
theorem IsUnknot.not_hyperbolic {L : Set S3} (hL : IsUnknot L) : ¬ IsHyperbolicOfFiniteVolume (Lᶜ : Set S3) := by
  obtain ⟨φ, hφ⟩ := hL
  have h1 : φ '' Lᶜ = (CircleComplement.greatCircle)ᶜ := by rw [image_compl_eq φ.bijective, hφ]
  exact not_hyperbolic_of_circle_prod
    ((CircleComplement.complHomeo.trans (Homeomorph.setCongr h1.symm)).trans (φ.image Lᶜ).symm)

end QOU.HyperbolicVolume
