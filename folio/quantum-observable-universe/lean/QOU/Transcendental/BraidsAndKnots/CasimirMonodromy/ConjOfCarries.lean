import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfIsFlatOn
import QOU.BraidsAndKnots.CasimirMonodromyData

/-!
# Relabelling the points conjugates the transport

If `S` carries the residues by `π`, then `S ω(z ∘ π)(u ∘ π) = ω(z)(u) S` for the connection form
`ω(z)(u) = κ Σ_{a,b} (u_a − u_b)/(z_a − z_b) Ω_ab`. So transport along a relabelled path is
transport along the path, conjugated by `S`.

Archimedean step: T3 `conj_of_carries` (a conjugated solution solves the conjugated equation).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

theorem IsTransport.conj_of_carries {Ω : Fin (m + 1) → Fin (m + 1) → A} (κ : ℂ) {S : Aˣ}
    {π : Equiv.Perm (Fin (m + 1))} (hS : Carries Ω (S : A) π)
    {γ γ' : ℝ → Fin (m + 1) → ℂ} {U : ℝ → A} (hU : IsTransport (kzFormOf Ω κ) γ γ' U) :
    IsTransport (kzFormOf Ω κ) (fun t => γ t ∘ π) (fun t => γ' t ∘ π)
      (fun t => ↑S⁻¹ * U t * S) := by
  refine ⟨by simp [hU.1], fun t ht => ?_⟩
  refine (((hU.2 t ht).const_mul (↑S⁻¹ : A)).mul_const (S : A)).congr_deriv ?_
  have h : (S : A) * kzFormOf Ω κ (γ t ∘ π) (γ' t ∘ π) = kzFormOf Ω κ (γ t) (γ' t) * S := by
    rw [kzFormOf_apply, kzFormOf_apply, mul_smul_comm, smul_mul_assoc, ← hS.kzOpOf]
    rfl
  have h' : kzFormOf Ω κ (γ t ∘ π) (γ' t ∘ π) * ↑S⁻¹ = ↑S⁻¹ * kzFormOf Ω κ (γ t) (γ' t) := by
    rw [Units.eq_inv_mul_iff_mul_eq, ← mul_assoc, h, mul_assoc, Units.mul_inv, mul_one]
  show ↑S⁻¹ * (kzFormOf Ω κ (γ t) (γ' t) * U t) * S =
    kzFormOf Ω κ (γ t ∘ π) (γ' t ∘ π) * (↑S⁻¹ * U t * S)
  simp only [← mul_assoc]
  rw [h']

end KZHolonomy
