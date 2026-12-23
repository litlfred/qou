import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.FundSol
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.KzFormOfSmul

/-!
# The KZ monodromy of general residues is entire in the coupling

The statement of `differentiable_kzBraidRep_σ` for any residues with the 4T relations that are
permuted by `P`.

Archimedean step: T1 differentiable_kzBraidRepOf_σ
-/

set_option autoImplicit false

open Set
namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}

/-- **The image of a braid generator is entire in `κ`.** -/
theorem differentiable_kzBraidRepOf_σ (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω)
    (j : Fin m) : Differentiable ℂ (fun κ : ℂ => (kzBraidRepOf hΩ κ hP (σ j) : A)) := by
  simp only [kzBraidRepOf_σ]
  refine (differentiable_const _).mul (differentiable_fundSol_param
    (continuousOn_genCoeffOf hΩ 1 j) (U := fun κ => genFundOf hΩ κ j) fun κ => ?_)
  have h := genFundOf_spec hΩ κ j
  unfold IsTransport at h
  simpa only [kzFormOf_eq_smul Ω κ] using h

end KZHolonomy
