import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds

/-!
# `ClausenValueBounds`, step 1 of 10: `summable_one_div_add_one_sq`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

/-- Shifted inverse squares are summable. -/
theorem summable_one_div_add_one_sq :
    Summable (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2) := by
  have h0 : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) :=
    (Real.summable_one_div_nat_pow (p := 2)).mpr one_lt_two
  have h := (summable_nat_add_iff 1).mpr h0
  refine h.congr fun k => ?_
  push_cast
  ring

end QOU.Knot
