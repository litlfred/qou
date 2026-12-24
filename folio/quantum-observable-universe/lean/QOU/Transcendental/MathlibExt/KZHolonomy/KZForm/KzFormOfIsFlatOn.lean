import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.ContinuousOnKzTerm

/-!
# `KZForm`, step 11a: `kzFormOf_isFlatOn`

The KZ form with any residues satisfying the 4T relations (`General.FourT`) is flat on
configuration space. The analytic part (differentiability, symmetric derivative) is the
residue-free argument of `kzForm_isFlatOn`; the curvature term vanishes by
`kzOpOf_dlog_commute` (Kohno's criterion, sufficiency direction). Step 2a of the higher-spin
Drinfeld–Kohno plan (`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`).
The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzFormOf_isFlatOn
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

theorem kzFormOf_isFlatOn {Ω : Fin n → Fin n → A} (hΩ : General.FourT Ω) (κ : ℂ) :
    IsFlatOn (kzFormOf Ω κ) (kzForm'Of Ω κ) (confSet n) where
  hasFDerivAt y hy := by
    have : kzFormOf Ω κ = fun z => ∑ a, ∑ b, (κ * (z a - z b)⁻¹) • kzLOf Ω a b := by
      funext z; rfl
    rw [this]
    exact HasFDerivAt.fun_sum fun a _ => HasFDerivAt.fun_sum fun b _ =>
      hasFDerivAt_kzTerm Ω κ a b fun h he => h (hy he)
  continuousOn := by
    haveI : ContinuousAdd ((Fin n → ℂ) →L[ℝ] (Fin n → ℂ) →L[ℝ] A) :=
      (SeminormedAddCommGroup.toIsTopologicalAddGroup
      (E := (Fin n → ℂ) →L[ℝ] (Fin n → ℂ) →L[ℝ] A)).toContinuousAdd
    have : kzForm'Of Ω κ =
        fun z => ∑ a, ∑ b, (kzCoeff' κ z a b • pairDiff a b).smulRight (kzLOf Ω a b) := by
      funext z; rfl
    rw [this]
    exact continuousOn_finset_sum _ fun a _ => continuousOn_finset_sum _ fun b _ =>
      continuousOn_kzTerm Ω κ a b
  flat y hy u v := by
    rw [kzForm'_symm Ω κ y u v, sub_self, kzFormOf_apply, kzFormOf_apply,
      smul_mul_smul_comm, smul_mul_smul_comm, kzOpOf_dlog_commute hΩ hy u v, sub_self]

end KZHolonomy
