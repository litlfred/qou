import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.IsTransportCompPerm
import MathlibExt.KZHolonomy.EquivariantResidues

/-!
# `KZForm`, step 13a: `kzFormOf_comp_perm`

For residues permuted with the points (`General.Equivariant P Ω`), permuting a configuration
and a tangent vector conjugates the general KZ form by `P(π)`. Step 2a of the higher-spin
Drinfeld–Kohno plan (`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`).
The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzFormOf_comp_perm
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma kzFormOf_comp_perm {P : Equiv.Perm (Fin n) →* A} {Ω : Fin n → Fin n → A}
    (hP : General.Equivariant P Ω) (κ : ℂ) (π : Equiv.Perm (Fin n)) (z u : Fin n → ℂ) :
    kzFormOf Ω κ (z ∘ π) (u ∘ π) = P π⁻¹ * kzFormOf Ω κ z u * P π := by
  have h1 : P π⁻¹ * P π = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
  have heq : P π * kzFormOf Ω κ (z ∘ π) (u ∘ π) = kzFormOf Ω κ z u * P π := by
    rw [kzFormOf_apply, kzFormOf_apply, mul_smul_comm, smul_mul_assoc]
    exact congrArg (κ • ·) (General.kzOpOf_equivariant hP (dlogPair z u) π)
  rw [mul_assoc, ← heq, ← mul_assoc, h1, one_mul]

end KZHolonomy
