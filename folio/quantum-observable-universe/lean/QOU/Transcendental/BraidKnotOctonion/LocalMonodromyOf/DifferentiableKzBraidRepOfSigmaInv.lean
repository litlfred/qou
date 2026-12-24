import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.DifferentiableKzBraidRepOfSigma

/-!
# The inverse KZ generators are entire in the coupling

`θ_κ(σ_j)⁻¹` is the ring inverse of a unit that depends differentiably on `κ`, so it is entire
too (`DifferentiableAt.inverse`).

Archimedean step: T1 differentiable_kzBraidRepOf_σ_inv
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- The image of an inverse braid generator under `kzBraidRepOf` is entire in the coupling. -/
theorem differentiable_kzBraidRepOf_σ_inv {P : Equiv.Perm (Fin (m + 1)) →* A}
    {Ω : Fin (m + 1) → Fin (m + 1) → A} (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω)
    (j : Fin m) : Differentiable ℂ (fun κ : ℂ => (((kzBraidRepOf hΩ κ hP (σ j))⁻¹ : Aˣ) : A)) := by
  intro κ
  have h := (differentiable_kzBraidRepOf_σ hΩ hP j κ).inverse (Units.isUnit _)
  refine h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun κ' => ?_)
  exact (Ring.inverse_unit _).symm

end KZHolonomy
