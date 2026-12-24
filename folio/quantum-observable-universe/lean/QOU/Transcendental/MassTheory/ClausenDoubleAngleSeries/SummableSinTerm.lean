import QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries.SummableBoundedDivSq

/-!
# `ClausenDoubleAngleSeries`, step 2 of 5: `summable_sin_term`

Split from `QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenDoubleAngleSeries.lean`.

Archimedean step: T2 summable_sin_term
-/

namespace QOU.Archimedean.ClausenDoubleAngleSeries
open _root_.ClausenFunctionMathlibFiller

open _root_.ClausenFunctionMathlibFiller
open _root_.ClausenFunctionMathlibFiller

theorem summable_sin_term (θ : ℝ) :
    Summable (fun k : ℕ => Real.sin (((k : ℝ) + 1) * θ) / ((k : ℝ) + 1) ^ 2) :=
  summable_bounded_div_sq _ (fun _ => abs_le.mpr ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩)

end QOU.Archimedean.ClausenDoubleAngleSeries
