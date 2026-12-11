import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.SummableOfAbsLeGeometric

/-!
# `abs_partial_sub_tsum_le_geometric`

One link of `QOU.Transcendental.Core.GeometricSeriesLocatedCut`:
Geometrically dominated series as located cuts, with an explicit rate.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 abs_partial_sub_tsum_le_geometric
-/

set_option autoImplicit false

namespace QOU.Transcendental.GeometricSeriesLocatedCut

open QOU.Core.CutLimit

variable {f : ℕ → ℝ} {C r : ℝ}

/-- **The rate.** `|∑_{k<n} f k − ∑' k, f k| ≤ C·rⁿ/(1 − r)`. -/
theorem abs_partial_sub_tsum_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) (n : ℕ) :
    |(∑ k ∈ Finset.range n, f k) - ∑' k, f k| ≤ C * r ^ n / (1 - r) := by
  have hsum := summable_of_abs_le_geometric hr0 hr h
  have hb : ∀ i : ℕ, ‖f (i + n)‖ ≤ C * r ^ n * r ^ i := by
    intro i
    rw [Real.norm_eq_abs]
    calc |f (i + n)| ≤ C * r ^ (i + n) := h _
      _ = C * r ^ n * r ^ i := by ring
  have hmaj : Summable (fun i : ℕ => C * r ^ n * r ^ i) :=
    (summable_geometric_of_lt_one hr0 hr).mul_left _
  have hnorm : Summable (fun i : ℕ => ‖f (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb hmaj
  rw [← hsum.sum_add_tsum_nat_add n, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, f (i + n)|
      = ‖∑' i : ℕ, f (i + n)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖f (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, C * r ^ n * r ^ i := Summable.tsum_le_tsum hb hnorm hmaj
    _ = C * r ^ n / (1 - r) := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr, div_eq_mul_inv]

end QOU.Transcendental.GeometricSeriesLocatedCut
