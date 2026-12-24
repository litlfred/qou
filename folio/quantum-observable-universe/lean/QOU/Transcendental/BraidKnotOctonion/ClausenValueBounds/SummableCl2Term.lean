import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.NormCl2TermLe

/-!
# `ClausenValueBounds`, step 3 of 10: `summable_cl2Term`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

theorem summable_cl2Term : Summable cl2Term :=
  Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    norm_cl2Term_le summable_one_div_add_one_sq)

end QOU.Knot
