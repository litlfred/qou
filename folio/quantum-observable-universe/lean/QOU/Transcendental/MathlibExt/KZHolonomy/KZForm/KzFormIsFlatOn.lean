import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.ContinuousOnKzTerm

/-!
# `KZForm`, step 11 of 13: `kzForm_isFlatOn`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzForm_isFlatOn
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

theorem kzForm_isFlatOn (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) :
    IsFlatOn (kzForm ρ κ c) (kzForm' ρ κ c) (confSet n) where
  hasFDerivAt y hy := by
    have : kzForm ρ κ c = fun z => ∑ a, ∑ b, (κ * (z a - z b)⁻¹) • kzL ρ c a b := by
      funext z; rfl
    rw [this]
    exact HasFDerivAt.fun_sum fun a _ => HasFDerivAt.fun_sum fun b _ =>
      hasFDerivAt_kzTerm ρ κ c a b fun h he => h (hy he)
  continuousOn := by
    haveI : ContinuousAdd ((Fin n → ℂ) →L[ℝ] (Fin n → ℂ) →L[ℝ] A) :=
      (SeminormedAddCommGroup.toIsTopologicalAddGroup
      (E := (Fin n → ℂ) →L[ℝ] (Fin n → ℂ) →L[ℝ] A)).toContinuousAdd
    have : kzForm' ρ κ c =
        fun z => ∑ a, ∑ b, (kzCoeff' κ z a b • pairDiff a b).smulRight (kzL ρ c a b) := by
      funext z; rfl
    rw [this]
    exact continuousOn_finset_sum _ fun a _ => continuousOn_finset_sum _ fun b _ =>
      continuousOn_kzTerm ρ κ c a b
  flat y hy u v := by
    rw [kzForm'_symm ρ κ c y u v, sub_self, kzForm_apply, kzForm_apply,
      smul_mul_smul_comm, smul_mul_smul_comm, kzOp_commute ρ c hy u v, sub_self]

end KZHolonomy
