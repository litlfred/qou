import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.SqrtThreeLt

/-!
# `ClausenValueBounds`, step 9 of 10: `abs_Cl_2_pi_div_three_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

/-- **Certified bound on the Clausen value.** The exact rational-times-`√3`
    24-term partial sum approximates `Cl₂(π/3)` within `1/24`. -/
theorem abs_Cl_2_pi_div_three_sub_le :
    |ClausenFunctionMathlibFiller.Cl_2 (π / 3)
      - (414173156523019011 / 707846096282124800 : ℝ) * Real.sqrt 3|
      ≤ 1 / 24 := by
  have hsplit := summable_cl2Term.sum_add_tsum_nat_add 24
  rw [cl2_pi3_eq_tsum, ← hsplit, S24_eq, add_sub_cancel_left]
  exact tail_le

end QOU.Knot
