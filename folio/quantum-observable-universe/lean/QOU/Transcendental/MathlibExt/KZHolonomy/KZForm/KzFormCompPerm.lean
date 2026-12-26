import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormZero

/-!
# `KZForm`, step 2 of 3: `kzForm_comp_perm`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzForm_comp_perm
-/


open Equiv Finset

namespace KZHolonomy

variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]


lemma kzForm_comp_perm (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) (π : Equiv.Perm (Fin n))
    (z u : Fin n → ℂ) :
    kzForm ρ κ c (z ∘ π) (u ∘ π) = ρ π⁻¹ * kzForm ρ κ c z u * ρ π := by
  have h1 : ρ π⁻¹ * ρ π = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
  rw [mul_assoc, ← kzForm_equivariant, ← mul_assoc, h1, one_mul]


end KZHolonomy
