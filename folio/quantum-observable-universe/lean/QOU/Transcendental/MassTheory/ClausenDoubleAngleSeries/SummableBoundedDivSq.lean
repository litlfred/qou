import Mathlib.Analysis.PSeries
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller

/-!
# `ClausenDoubleAngleSeries`, step 1 of 5: `summable_bounded_div_sq`

Split from `QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenDoubleAngleSeries.lean`.

Archimedean step: T2 summable_bounded_div_sq
-/

namespace QOU.Archimedean.ClausenDoubleAngleSeries
open _root_.ClausenFunctionMathlibFiller

open _root_.ClausenFunctionMathlibFiller
open _root_.ClausenFunctionMathlibFiller

/-- Every sequence `a k / (k+1)²` with `|a k| ≤ 1` is summable. -/
theorem summable_bounded_div_sq (a : ℕ → ℝ) (ha : ∀ k, |a k| ≤ 1) :
    Summable (fun k : ℕ => a k / ((k : ℝ) + 1) ^ 2) := by
  have hsum : Summable (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2) := by
    have h : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) :=
      Real.summable_one_div_nat_pow.mpr (by norm_num)
    exact ((summable_nat_add_iff 1).2 h).congr (fun n => by push_cast; ring)
  refine Summable.of_norm_bounded hsum (fun k => ?_)
  rw [Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < ((k : ℝ) + 1) ^ 2)]
  gcongr
  exact ha k

end QOU.Archimedean.ClausenDoubleAngleSeries
