import QOU.SpecialFunctions.QMehlerHeineTerm
import QOU.Transcendental.SpecialFunctions.QMehlerHeine.ProdNormLe

/-!
# The ratio of the terms is bounded in `n` and `k`

Both products in `ratio` have distinct exponents, so `prod_norm_le` bounds each of them.

Archimedean step: T3 ratio_norm_le
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset Filter Topology

variable {R : Type*} [NormedCommRing R] [NormOneClass R]

/-- `ratio` is bounded uniformly in `n` and `k`. -/
theorem ratio_norm_le {q : R} (hq1 : ‖q‖ < 1) (c : R) (n k : ℕ) :
    ‖ratio q c n k‖ ≤ Real.exp ((1 - ‖q‖)⁻¹ * ‖(1 : R)‖) * Real.exp ((1 - ‖q‖)⁻¹ * ‖c‖) := by
  unfold ratio
  split_ifs with h
  · rw [prod_mul_distrib]
    refine (norm_mul_le _ _).trans (mul_le_mul ?_ ?_ (norm_nonneg _) (Real.exp_nonneg _))
    · refine (Finset.norm_prod_le _ _).trans ?_
      have := prod_norm_le q 1 hq1 k (fun j => n - j) (fun i hi j hj hij => by
        simp only [coe_range, Set.mem_Iio] at hi hj; simp only at hij; omega)
      simpa using this
    · refine (Finset.norm_prod_le _ _).trans ?_
      exact prod_norm_le q c hq1 k (fun j => n + 1 + j) (fun i _ j _ hij => by
        simp only at hij; omega)
  · rw [norm_zero]; positivity

end QOU.SpecialFunctions.QMehlerHeine
