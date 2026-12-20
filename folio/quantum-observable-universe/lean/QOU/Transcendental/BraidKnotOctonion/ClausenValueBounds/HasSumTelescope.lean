import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.SummableCl2Term

/-!
# `ClausenValueBounds`, step 4 of 10: `hasSum_telescope`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

/-- The telescoping tail series `Σ (1/(i+24) − 1/(i+25))` sums to `1/24`. -/
theorem hasSum_telescope :
    HasSum (fun i : ℕ => 1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25))
      (1 / 24) := by
  have hpos : ∀ i : ℕ, 0 ≤ 1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25) := by
    intro i
    have h1 : (0 : ℝ) < (i : ℝ) + 24 := by positivity
    have h3 : 1 / ((i : ℝ) + 25) ≤ 1 / ((i : ℝ) + 24) := by
      gcongr
      linarith
    linarith
  refine (hasSum_iff_tendsto_nat_of_nonneg hpos _).mpr ?_
  have htel : ∀ n : ℕ,
      (∑ i ∈ Finset.range n, (1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25)))
        = 1 / 24 - 1 / ((n : ℝ) + 24) := by
    intro n
    have h := Finset.sum_range_sub' (f := fun i : ℕ => 1 / ((i : ℝ) + 24)) n
    calc (∑ i ∈ Finset.range n, (1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25)))
        = ∑ i ∈ Finset.range n,
            ((fun i : ℕ => 1 / ((i : ℝ) + 24)) i
              - (fun i : ℕ => 1 / ((i : ℝ) + 24)) (i + 1)) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          push_cast
          ring
      _ = 1 / (((0 : ℕ) : ℝ) + 24) - 1 / ((n : ℝ) + 24) := h
      _ = 1 / 24 - 1 / ((n : ℝ) + 24) := by norm_num
  simp only [htel]
  have hx : Filter.Tendsto (fun n : ℕ => (n : ℝ) + 24)
      Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_add_const_right _ 24 tendsto_natCast_atTop_atTop
  have h0 : Filter.Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 24))
      Filter.atTop (nhds 0) := by
    have := tendsto_inv_atTop_zero.comp hx
    simpa [Function.comp_def, one_div] using this
  have h1 := Filter.Tendsto.const_sub (1 / 24 : ℝ) h0
  simpa using h1

end QOU.Knot
