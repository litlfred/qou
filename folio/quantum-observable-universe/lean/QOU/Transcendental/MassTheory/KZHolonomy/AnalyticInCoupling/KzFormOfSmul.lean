import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfApply

/-!
# The KZ form is linear in the coupling

Archimedean step: T1 kzFormOf_eq_smul
-/

set_option autoImplicit false

namespace KZHolonomy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The KZ form is linear in the coupling. -/
lemma kzFormOf_eq_smul (Ω : Fin (m + 1) → Fin (m + 1) → A) (κ : ℂ) (z u : Fin (m + 1) → ℂ) :
    kzFormOf Ω κ z u = κ • kzFormOf Ω 1 z u := by
  rw [kzFormOf_apply, kzFormOf_apply, one_smul]

end KZHolonomy
