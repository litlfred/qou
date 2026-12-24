import QOU.Transcendental.MathlibExt.RothSiegelBound.NormAuxMatrixIntLe

/-!
# `RothSiegelBound`: unconditional `‖auxMatrixInt‖ ≤ c(K) · (2B)^{Σ r_h}`

Split from `QOU.Transcendental.MathlibExt.RothSiegelBound` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 norm_auxMatrixInt_le_house
-/

open NumberField Finset
open scoped RothSiegelNorm

namespace MvPolynomial

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

open private c c_nonneg from Mathlib.NumberTheory.NumberField.House in
/-- **The matrix bound, unconditional.**  `norm_auxMatrixInt_le` with its one hypothesis supplied
from `abs_basis_repr_le`, so the arc owes nothing here. -/
theorem norm_auxMatrixInt_le_house [DecidableEq (K →+* ℂ)]
    (r : Fin m → ℕ) (α : Fin m → 𝓞 K) (μ : ℚ) {B : ℝ} (hB1 : 1 ≤ B)
    (hα : ∀ h, house ((algebraMap (𝓞 K) K) (α h)) ≤ B) :
    ‖auxMatrixInt r α μ‖ ≤ c K * (2 * B) ^ (∑ h, r h) :=
  norm_auxMatrixInt_le r α μ (c_nonneg K) hB1 hα (fun x l => abs_basis_repr_le x l)

end MvPolynomial
