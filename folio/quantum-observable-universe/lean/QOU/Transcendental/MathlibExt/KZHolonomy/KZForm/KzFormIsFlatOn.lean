import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfIsFlatOn

/-!
# `KZForm`, step 11 of 13: `kzForm_isFlatOn`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzForm_isFlatOn
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The permutation case of `kzFormOf_isFlatOn`: the residues `ρ(s_ab) − c` satisfy 4T
(`kzResidue_fourT`). -/
theorem kzForm_isFlatOn (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) :
    IsFlatOn (kzForm ρ κ c) (kzForm' ρ κ c) (confSet n) :=
  kzFormOf_isFlatOn (kzResidue_fourT ρ c) κ

end KZHolonomy
