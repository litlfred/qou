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
  have hb := fun i => (weylDim_pos hqq hq hu (Pi.single i 1)).ne'.isUnit
  have hm : 0 < (1 - q⁻¹ ^ 2) ^ #(rootIntervals k) :=
    pow_pos (by nlinarith [qi_pos hqq hq, qi_lt_one hqq hq]) _
  exact Summable.of_nonneg_of_le (fun l => (strandWeight_pos hqq hq hu hb l).le)
    (fun l => (le_div_iff₀ hm).2 (strandWeight_le hqq hq hu hb l))
    ((summable_prod_geometric (k - 1) _ (fun m => (ratio_mem hqq hq hu hb m).1)
      (fun m => (ratio_mem hqq hq hu hb m).2)).div_const _)

end QOU.MTower.StrandBindingCost
