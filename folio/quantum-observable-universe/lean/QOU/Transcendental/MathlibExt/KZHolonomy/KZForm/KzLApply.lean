import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.PairDiffSelf

/-!
# `KZForm`, step 4 of 13: `kzL_apply`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzL_apply
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

-- The residue `resid ρ c a b = ρ(s_ab) - c` is `KZHolonomy.resid` in `QOU.Core.KZLocalMonodromyAlgebra`.

/-- `u ↦ (u_a - u_b) • Ω_ab` for an arbitrary residue family `Ω`. -/
noncomputable def kzLOf (Ω : Fin n → Fin n → A) (a b : Fin n) : (Fin n → ℂ) →L[ℝ] A :=
  (pairDiff a b).smulRight (Ω a b)

/-- `u ↦ (u_a - u_b) • (ρ(s_ab) - c)`. -/
noncomputable def kzL (ρ : Equiv.Perm (Fin n) →* A) (c : ℂ) (a b : Fin n) :
    (Fin n → ℂ) →L[ℝ] A :=
  kzLOf (resid ρ c) a b

@[simp] lemma kzL_apply (ρ : Equiv.Perm (Fin n) →* A) (c : ℂ) (a b : Fin n)
    (u : Fin n → ℂ) :
    kzL ρ c a b u = (u a - u b) • resid ρ c a b := rfl

end KZHolonomy
