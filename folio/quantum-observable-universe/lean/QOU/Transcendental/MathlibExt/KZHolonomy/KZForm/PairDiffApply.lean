import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.IsOpenConfSet

/-!
# `KZForm`, step 2 of 13: `pairDiff_apply`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 pairDiff_apply
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The real-linear form `u ↦ u_a - u_b`. -/
noncomputable def pairDiff (a b : Fin n) : (Fin n → ℂ) →L[ℝ] ℂ :=
  ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin n => ℂ) a -
    ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin n => ℂ) b

@[simp] lemma pairDiff_apply (a b : Fin n) (u : Fin n → ℂ) : pairDiff a b u = u a - u b := rfl

end KZHolonomy
