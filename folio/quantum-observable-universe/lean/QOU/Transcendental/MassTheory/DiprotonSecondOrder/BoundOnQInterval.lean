import QOU.Transcendental.MassTheory.DiprotonSecondOrder.BoundAtSmallHSq
import QOU.Transcendental.MassTheory.DiprotonSecondOrder

/-!
# `DiprotonSecondOrder`, step 6 of 6: `bound_on_q_interval`

Split from `QOU.Transcendental.MassTheory.DiprotonSecondOrder` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bound_on_q_interval
-/

namespace QOU.Mass.DiprotonSecondOrder

open QOU.Mass.GammaGammaWordSelection

open QOU.Mass.GammaGammaVertexOrder

/-- The same statement at the proton pin's bound, written on `q` so the chain from the
substrate modulus to the order is visible: `1 < q ≤ 23/20` forces the `h²` ceiling. -/
theorem bound_on_q_interval {α q r : ℝ} (hα : 0 < α) (hr : 0 < r) (hq1 : 1 < q)
    (hq2 : q ≤ 23 / 20) :
    |-α * Real.log (1 + (q - q⁻¹) ^ 2 * r)| ≤ α * r / 10 := by
  have hqpos : 0 < q := by linarith
  have hpos : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
    linarith
  exact bound_at_small_h_sq hα hr (ne_of_gt hpos) (h_sq_le_of_q_le hq1.le hq2)

end QOU.Mass.DiprotonSecondOrder
