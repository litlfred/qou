import QOU.MassTheory.MTower.StrandWeightBound
import QOU.Transcendental.MassTheory.MTower.StrandGeneralCostReal.GeometricSummable

/-!
# The colour weights of a strand of any degree have a finite total

**Human statement.** Let `q > 1`. By `StrandWeightBound` each weight is below a constant times a product of geometric
sequences with ratios below one. So the total over all colours is finite, at every degree.

Archimedean step: T2 strandWeight_summable

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset

theorem strandWeight_summable {q : ℝ} (hq : 1 < q) (k : ℕ) : Summable (strandWeight q q⁻¹ k) := by
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have hu : IsUnit (weylNum q q⁻¹ k 0) := (weylNum_pos hqq hq k 0).ne'.isUnit
  have hd := fun m => weylDim_pos hqq hq hu (Pi.single m 1)
  exact Summable.of_nonneg_of_le (fun l => (strandWeight_pos_field hq k l).le)
    (strandWeight_le_field hq k)
    ((summable_prod_geometric (k - 1) (fun m => q ^ rootsThrough k m / weylDim q q⁻¹ k (Pi.single m 1))
      (fun m => (div_pos (pow_pos (by linarith) _) (hd m)).le)
      (fun m => (div_lt_one (hd m)).2 (lt_weylDim_single hqq hq hu m))).mul_left _)

end QOU.MTower.StrandBindingCost
