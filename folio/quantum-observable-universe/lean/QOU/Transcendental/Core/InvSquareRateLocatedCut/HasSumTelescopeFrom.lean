import QOU.Core.InvSqTelescope
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.CutLimit

/-!
# `hasSum_telescope_from`

One link of `QOU.Transcendental.Core.InvSquareRateLocatedCut`:
Inverse-square dominated series as located cuts: the bare rate.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 hasSum_telescope_from
-/

set_option autoImplicit false
namespace QOU.Transcendental.InvSquareRateLocatedCut
open QOU.Core.CutLimit

/-- The telescoping majorant sums to `2/(n+1)` from index `n` on. -/
theorem hasSum_telescope_from (n : ℕ) :
    HasSum (fun i : ℕ => 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ))
      (2 / ((n : ℝ) + 1)) := by
  have hpos : ∀ i : ℕ, 0 ≤ 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ) := by
    intro i
    have : 2 / ((i + n : ℕ) + 2 : ℝ) ≤ 2 / ((i + n : ℕ) + 1 : ℝ) := by
      gcongr
      linarith
    linarith
  refine (hasSum_iff_tendsto_nat_of_nonneg hpos _).mpr ?_
  have htel : ∀ m : ℕ, (∑ i ∈ Finset.range m,
      (2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ)))
        = 2 / ((n : ℝ) + 1) - 2 / ((m + n : ℕ) + 1 : ℝ) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ, ih]
      push_cast
      ring
  simp_rw [htel]
  have h0 : Filter.Tendsto (fun m : ℕ => 2 / ((m + n : ℕ) + 1 : ℝ)) Filter.atTop (nhds 0) := by
    have : Filter.Tendsto (fun m : ℕ => ((m + n : ℕ) : ℝ) + 1) Filter.atTop Filter.atTop := by
      refine Filter.tendsto_atTop_add_const_right _ _ ?_
      exact tendsto_natCast_atTop_atTop.comp (Filter.tendsto_add_atTop_nat n)
    exact this.const_div_atTop 2
  simpa using (tendsto_const_nhds (x := 2 / ((n : ℝ) + 1))).sub h0

end QOU.Transcendental.InvSquareRateLocatedCut
