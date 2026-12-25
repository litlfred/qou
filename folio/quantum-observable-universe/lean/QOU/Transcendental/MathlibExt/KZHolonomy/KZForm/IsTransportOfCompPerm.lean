import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfCompPerm

/-!
# `KZForm`, step 13b: `IsTransport.comp_permOf`

For equivariant residues, if `U` is the transport of the general KZ form along `γ`, then
`P(π)⁻¹ U P(π)` is the transport along the permuted path `γ ∘ π`. Step 2a of the higher-spin
Drinfeld–Kohno plan. The file's overview is in `KZForm.lean`.

Archimedean step: T1 IsTransport.comp_permOf
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

theorem IsTransport.comp_permOf {P : Equiv.Perm (Fin n) →* A} {Ω : Fin n → Fin n → A}
    (hP : General.Equivariant P Ω) {κ : ℂ}
    (π : Equiv.Perm (Fin n)) {γ γ' : ℝ → Fin n → ℂ} {U : ℝ → A}
    (hU : IsTransport (kzFormOf Ω κ) γ γ' U) :
    IsTransport (kzFormOf Ω κ) (fun t => γ t ∘ π) (fun t => γ' t ∘ π)
      (fun t => P π⁻¹ * U t * P π) := by
  have h1 : P π⁻¹ * P π = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
  have h2 : P π * P π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  refine ⟨?_, fun t ht => ?_⟩
  · simp only [hU.1, mul_one, h1]
  · refine (((hU.2 t ht).const_mul (P π⁻¹)).mul_const (P π)).congr_deriv ?_
    show P π⁻¹ * (kzFormOf Ω κ (γ t) (γ' t) * U t) * P π =
      kzFormOf Ω κ (γ t ∘ π) (γ' t ∘ π) * (P π⁻¹ * U t * P π)
    rw [kzFormOf_comp_perm hP]
    symm
    calc P π⁻¹ * kzFormOf Ω κ (γ t) (γ' t) * P π * (P π⁻¹ * U t * P π)
        = P π⁻¹ * kzFormOf Ω κ (γ t) (γ' t) * (P π * P π⁻¹) * U t * P π := by
          simp only [mul_assoc]
      _ = P π⁻¹ * (kzFormOf Ω κ (γ t) (γ' t) * U t) * P π := by
          rw [h2, mul_one]; simp only [mul_assoc]

end KZHolonomy
