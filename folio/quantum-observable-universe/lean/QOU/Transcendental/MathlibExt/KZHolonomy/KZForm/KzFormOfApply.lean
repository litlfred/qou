import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormApply
import MathlibExt.KZHolonomy.AlgebraicCurvatureAndBraidPerm

/-!
# `KZForm`, step 5b: `kzFormOf_apply`

The KZ form for an arbitrary residue family evaluates to the operator `General.kzOpOf` of
`MathlibExt.KZHolonomy.FlatnessGeneral` with the weights `d log(z_a − z_b)(u)`. Step 2a of the
higher-spin Drinfeld–Kohno plan (`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`).
The file's overview is in `KZForm.lean`.

Archimedean step: T1 kzFormOf_apply
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

theorem kzFormOf_apply (Ω : Fin n → Fin n → A) (κ : ℂ) (z u : Fin n → ℂ) :
    kzFormOf Ω κ z u = κ • General.kzOpOf Ω (dlogPair z u) := by
  rw [show kzFormOf Ω κ z u = QOU.Core.ArnoldFormLinear.form (S := ℝ)
      (fun a b => κ * (z a - z b)⁻¹) Ω u from
    LinearMap.congr_fun
      (coe_arnoldSum _ (fun _ _ => rfl) (fun a b => κ * (z a - z b)⁻¹) Ω) u,
    QOU.Core.ArnoldFormLinear.form_apply]
  simp only [General.kzOpOf, Finset.smul_sum, smul_smul, dlogPair]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [div_eq_mul_inv, mul_left_comm, mul_comm (u a - u b)]

end KZHolonomy
