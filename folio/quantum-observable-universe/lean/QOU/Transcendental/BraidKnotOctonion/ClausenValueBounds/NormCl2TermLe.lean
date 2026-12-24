import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.SummableOneDivAddOneSq

/-!
# `ClausenValueBounds`, step 2 of 10: `norm_cl2Term_le`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

theorem norm_cl2Term_le (k : ℕ) : ‖cl2Term k‖ ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  unfold cl2Term
  rw [norm_div, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hk]
  gcongr
  exact abs_le.mpr ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩

end QOU.Knot
