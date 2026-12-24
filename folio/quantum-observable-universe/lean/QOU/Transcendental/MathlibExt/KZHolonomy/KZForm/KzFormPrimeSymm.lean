import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormPrimeApply

/-!
# `KZForm`, step 7 of 13: `kzForm'_symm`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzForm'_symm
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma kzForm'_symm (Ω : Fin n → Fin n → A) (κ : ℂ) (z δ u : Fin n → ℂ) :
    kzForm'Of Ω κ z δ u = kzForm'Of Ω κ z u δ := by
  rw [kzForm'_apply, kzForm'_apply]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [mul_right_comm]

end KZHolonomy
