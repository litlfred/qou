import QOU.Core.InvSqTelescope
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.CutLimit
import QOU.Transcendental.Core.InvSquareRateLocatedCut.HasSumTelescopeFrom

/-!
# `abs_partial_sub_tsum_le_inv_sq`

One link of `QOU.Transcendental.Core.InvSquareRateLocatedCut`:
Inverse-square dominated series as located cuts: the bare rate.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 abs_partial_sub_tsum_le_inv_sq
-/

set_option autoImplicit false
namespace QOU.Transcendental.InvSquareRateLocatedCut
open QOU.Core.CutLimit
section General
variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)
include hf

/-- **The rate.** `|∑_{k<n} f k − ∑' k, f k| ≤ 2/(n+1)`. -/
theorem abs_partial_sub_tsum_le_inv_sq (n : ℕ) :
    |(∑ k ∈ Finset.range n, f k) - ∑' k, f k| ≤ 2 / ((n : ℝ) + 1) := by
  have hsum : Summable f := Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun k => by
      rw [Real.norm_eq_abs, Nat.add_zero]
      exact (hf k).trans (inv_sq_le_telescope _ (by positivity)))
    (hasSum_telescope_from 0).summable)
  have hsplit := hsum.sum_add_tsum_nat_add n
  have hb : ∀ i : ℕ, ‖f (i + n)‖
      ≤ 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ) := by
    intro i
    rw [Real.norm_eq_abs]
    exact (hf (i + n)).trans (inv_sq_le_telescope _ (by positivity))
  have hnorm : Summable (fun i : ℕ => ‖f (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb (hasSum_telescope_from n).summable
  rw [← hsplit, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, f (i + n)|
      = ‖∑' i : ℕ, f (i + n)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖f (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, (2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ)) :=
        Summable.tsum_le_tsum hb hnorm (hasSum_telescope_from n).summable
    _ = 2 / ((n : ℝ) + 1) := (hasSum_telescope_from n).tsum_eq

end General
end QOU.Transcendental.InvSquareRateLocatedCut
