import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzLApply

/-!
# `KZForm`, step 5 of 13: `kzForm_apply`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzForm_apply
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The KZ connection form for an arbitrary residue family `Ω`:
`ω_κ(z)(u) = κ Σ_{a,b} (u_a-u_b)/(z_a-z_b) Ω_ab`, as a real-linear map in `u`. -/
noncomputable def kzFormOf (Ω : Fin n → Fin n → A) (κ : ℂ) (z : Fin n → ℂ) :
    (Fin n → ℂ) →L[ℝ] A :=
  ∑ a, ∑ b, (κ * (z a - z b)⁻¹) • kzLOf Ω a b

/-- The coefficient `-κ/(z_a - z_b)²` of the derivative of `kzForm`. -/
noncomputable def kzCoeff' (κ : ℂ) (z : Fin n → ℂ) (a b : Fin n) : ℂ :=
  -(κ * ((z a - z b) ^ 2)⁻¹)

/-- The derivative of `kzFormOf` in `z`:
`ω'(z)(δ)(u) = -κ Σ_{a,b} (δ_a-δ_b)(u_a-u_b)/(z_a-z_b)² Ω_ab`. -/
noncomputable def kzForm'Of (Ω : Fin n → Fin n → A) (κ : ℂ) (z : Fin n → ℂ) :
    (Fin n → ℂ) →L[ℝ] (Fin n → ℂ) →L[ℝ] A :=
  ∑ a, ∑ b, (kzCoeff' κ z a b • pairDiff a b).smulRight (kzLOf Ω a b)

/-- The KZ connection form `ω_κ(z)(u) = κ Σ_{a,b} (u_a-u_b)/(z_a-z_b) (ρ(s_ab) - c)`,
as a real-linear map in `u`: `kzFormOf` at the permutation residues. -/
noncomputable def kzForm (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) (z : Fin n → ℂ) :
    (Fin n → ℂ) →L[ℝ] A :=
  kzFormOf (resid ρ c) κ z

/-- The derivative of `kzForm` in `z`: `kzForm'Of` at the permutation residues. -/
noncomputable def kzForm' (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) (z : Fin n → ℂ) :
    (Fin n → ℂ) →L[ℝ] (Fin n → ℂ) →L[ℝ] A :=
  kzForm'Of (resid ρ c) κ z

theorem kzForm_apply (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) (z u : Fin n → ℂ) :
    kzForm ρ κ c z u = κ • kzOp ρ c z u := by
  rw [show kzForm ρ κ c z u = QOU.Core.ArnoldFormLinear.form (S := ℝ)
      (fun a b => κ * (z a - z b)⁻¹) (resid ρ c) u from
    LinearMap.congr_fun
      (coe_arnoldSum _ (fun _ _ => rfl) (fun a b => κ * (z a - z b)⁻¹) (resid ρ c)) u,
    QOU.Core.ArnoldFormLinear.form_apply]
  simp only [kzOp, Finset.smul_sum, smul_smul, dlogPair, resid]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [div_eq_mul_inv, mul_left_comm, mul_comm (u a - u b)]

end KZHolonomy
