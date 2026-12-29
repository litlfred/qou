import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# A uniform bound for finite products of `1 - q^{e_j} c`

For distinct exponents `e_j` the product is at most `exp(‖c‖ / (1 - ‖q‖))`, whatever its length.

Archimedean step: T3 prod_norm_le
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset Filter Topology

variable {R : Type*} [NormedCommRing R] [NormOneClass R]

/-- `∏_{j<k} ‖1 - q^{e_j} c‖ ≤ exp(‖c‖ / (1 - ‖q‖))` for distinct exponents `e_j`. -/
theorem prod_norm_le (q c : R) (hq1 : ‖q‖ < 1) (k : ℕ) (e : ℕ → ℕ)
    (he : Set.InjOn e (range k)) :
    ∏ j ∈ range k, ‖1 - q ^ e j * c‖ ≤ Real.exp ((1 - ‖q‖)⁻¹ * ‖c‖) := by
  have h1 : ∀ j ∈ range k, ‖1 - q ^ e j * c‖ ≤ Real.exp (‖q‖ ^ e j * ‖c‖) := fun j _ => by
    calc _ ≤ ‖(1 : R)‖ + ‖q ^ e j * c‖ := norm_sub_le _ _
      _ ≤ 1 + ‖q‖ ^ e j * ‖c‖ := by
          rw [norm_one]; gcongr
          exact (norm_mul_le _ _).trans (by gcongr; exact norm_pow_le _ _)
      _ ≤ _ := by rw [add_comm]; exact Real.add_one_le_exp _
  refine (prod_le_prod₀ (fun _ _ => norm_nonneg _) h1).trans ?_
  rw [← Real.exp_sum, ← sum_mul]
  refine Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
  rw [← sum_image (f := fun i => ‖q‖ ^ i) he, ← tsum_geometric_of_lt_one (norm_nonneg _) hq1]
  exact (summable_geometric_of_lt_one (norm_nonneg _) hq1).sum_le_tsum _
    (fun _ _ => by positivity)

end QOU.SpecialFunctions.QMehlerHeine
