import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormCompPerm
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormZero

/-!
# `KZForm`, step 3 of 3: `IsTransport.comp_perm`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsTransport.comp_perm
-/


open Equiv Finset

namespace KZHolonomy

variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]


theorem IsTransport.comp_perm {ρ : Equiv.Perm (Fin n) →* A} {κ c : ℂ}
    (π : Equiv.Perm (Fin n)) {γ γ' : ℝ → Fin n → ℂ} {U : ℝ → A}
    (hU : IsTransport (kzForm ρ κ c) γ γ' U) :
    IsTransport (kzForm ρ κ c) (fun t => γ t ∘ π) (fun t => γ' t ∘ π)
      (fun t => ρ π⁻¹ * U t * ρ π) := by
  have h1 : ρ π⁻¹ * ρ π = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
  have h2 : ρ π * ρ π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  refine ⟨?_, fun t ht => ?_⟩
  · simp only [hU.1, mul_one, h1]
  · refine (((hU.2 t ht).const_mul (ρ π⁻¹)).mul_const (ρ π)).congr_deriv ?_
    show ρ π⁻¹ * (kzForm ρ κ c (γ t) (γ' t) * U t) * ρ π =
      kzForm ρ κ c (γ t ∘ π) (γ' t ∘ π) * (ρ π⁻¹ * U t * ρ π)
    rw [kzForm_comp_perm]
    symm
    calc ρ π⁻¹ * kzForm ρ κ c (γ t) (γ' t) * ρ π * (ρ π⁻¹ * U t * ρ π)
        = ρ π⁻¹ * kzForm ρ κ c (γ t) (γ' t) * (ρ π * ρ π⁻¹) * U t * ρ π := by
          simp only [mul_assoc]
      _ = ρ π⁻¹ * (kzForm ρ κ c (γ t) (γ' t) * U t) * ρ π := by
          rw [h2, mul_one]; simp only [mul_assoc]


end KZHolonomy
