import Mathlib.NumberTheory.NumberField.House

/-!
# Public names for the constants of Mathlib's `NumberField.House`

Mathlib's `Mathlib/NumberTheory/NumberField/House.lean` states Siegel's lemma and the
basis-coordinate bound with `private` constants `c` and `c₁`. Before Lean v4.35 downstream files
reached them with `open private c from Mathlib.NumberTheory.NumberField.House`; v4.35 removed that
command. This file gives the same constants public names. Each is *definitionally equal* to
Mathlib's private constant (same body), so the bounds below are Mathlib's statements unchanged,
only spelled with a nameable constant.

* `houseReprConst K` is Mathlib's `c K = finrank ℚ K * ‖(basisMatrix K)ᵀ⁻¹‖`.
* `houseSiegelConst K` is Mathlib's `c₁ K = finrank ℚ K * (max 1 (c K) * supOfBasis K)`.
-/

namespace NumberField

noncomputable section

open Module Matrix Finset

attribute [local instance] Matrix.seminormedAddCommGroup

variable (K : Type*) [Field K] [NumberField K] [DecidableEq (K →+* ℂ)]

/-- Mathlib's private `NumberField.house.c`: `finrank ℚ K` times the sup norm of the inverse
transpose of `basisMatrix K`. -/
def houseReprConst : ℝ := (finrank ℚ K) * ‖((basisMatrix K).transpose)⁻¹‖

theorem houseReprConst_nonneg : 0 ≤ houseReprConst K := by
  rw [houseReprConst]
  positivity

/-- Mathlib's private `supOfBasis K`: the largest house of the reindexed integral basis. -/
def houseSupOfBasis : ℝ := univ.sup' univ_nonempty
  fun r ↦ house (algebraMap (𝓞 K) K (((RingOfIntegers.basis K).reindex (equivReindex K).symm) r))

/-- Mathlib's private `c₁ K = finrank ℚ K * c₂ K`, with `c₂ K = max 1 (c K) * supOfBasis K`:
the constant in Siegel's lemma `NumberField.house.exists_ne_zero_int_vec_house_le`. -/
def houseSiegelConst : ℝ := finrank ℚ K * (max 1 (houseReprConst K) * houseSupOfBasis K)

/-- Mathlib's `NumberField.house.basis_repr_norm_le_const_mul_house`, with its private constant
named `houseReprConst K` (definitionally the same constant). -/
theorem basis_repr_norm_le_houseReprConst_mul_house (α : 𝓞 K) (i : K →+* ℂ) :
    ‖(((integralBasis K).reindex (equivReindex K).symm).repr α i : ℂ)‖ ≤
      houseReprConst K * house (algebraMap (𝓞 K) K α) :=
  house.basis_repr_norm_le_const_mul_house K α i

end

end NumberField
