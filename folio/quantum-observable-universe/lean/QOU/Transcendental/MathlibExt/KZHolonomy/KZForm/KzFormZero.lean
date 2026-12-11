import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormIsFlatOn

/-!
# `KZForm`, step 12 of 13: `kzForm_zero`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzForm_zero
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

theorem kzForm_zero (ρ : Equiv.Perm (Fin n) →* A) (c : ℂ) (z u : Fin n → ℂ) :
    kzForm ρ 0 c z u = 0 := by
  rw [kzForm_apply, zero_smul]

end KZHolonomy
