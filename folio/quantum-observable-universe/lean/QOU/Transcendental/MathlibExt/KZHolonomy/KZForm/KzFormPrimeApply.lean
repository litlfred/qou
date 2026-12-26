import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfApply

/-!
# `KZForm`, step 6 of 13: `kzForm'_apply`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzForm'_apply
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma kzForm'_apply (Ω : Fin n → Fin n → A) (κ : ℂ) (z δ u : Fin n → ℂ) :
    kzForm'Of Ω κ z δ u =
      ∑ a, ∑ b, (kzCoeff' κ z a b * (δ a - δ b) * (u a - u b)) • Ω a b := by
  -- At `δ`, `kzForm'Of` is the Arnold-class form with coefficients `kzCoeff'_ab (δ_a - δ_b)`.
  have hδ : kzForm'Of Ω κ z δ =
      ∑ a, ∑ b, (kzCoeff' κ z a b * (δ a - δ b)) • (pairDiff a b).smulRight (Ω a b) := by
    simp only [kzForm'Of, ContinuousLinearMap.coe_sum', Finset.sum_apply,
      ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.coe_smul', Pi.smul_apply,
      pairDiff_apply, smul_eq_mul, kzLOf]
  rw [hδ, ← ContinuousLinearMap.coe_coe, coe_arnoldSum _ (fun _ _ => rfl),
    QOU.Core.ArnoldFormLinear.form_apply]

end KZHolonomy
