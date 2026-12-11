import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.HasFDerivAtKzTerm

/-!
# `KZForm`, step 9 of 13: `smulRight_smul_eq`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 smulRight_smul_eq
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- Decomposing a complex coefficient into real and imaginary parts. -/
lemma smulRight_smul_eq (w : ℂ) (P : (Fin n → ℂ) →L[ℝ] ℂ)
    (L : (Fin n → ℂ) →L[ℝ] A) :
    (w • P).smulRight L = w.re • P.smulRight L + w.im • (Complex.I • P).smulRight L := by
  refine ContinuousLinearMap.ext fun δ => ContinuousLinearMap.ext fun u => ?_
  simp only [ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.coe_smul',
    Pi.smul_apply, ContinuousLinearMap.add_apply, smul_eq_mul]
  exact QOU.Core.ArnoldFormLinear.smul_decomp (S := ℝ) (Complex.re_add_im w).symm (P δ) (L u)

end KZHolonomy
