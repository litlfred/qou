import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.CatalanGEqClausenPiDivTwo

/-!
# `WhiteheadSaddleClausen`, step 11 of 28: `gridPrim_shift`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T1 gridPrim_shift
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-! ### Convergence bricks (qou-1gkf) — discharge `hsaddle` = the saddle-term limit. -/

/-- Grid Clausen-primitive `S'(N,K) = (π/N)·Σ_{j=1}^K log(2 sin(jπ/N))` — the
    object `QOU.Knot.abs_deviation_le` bounds by `−clausen(2Kπ/N)/2`. -/
noncomputable def gridPrim (N K : ℕ) : ℝ :=
  (π / N) * ∑ j ∈ Finset.Icc 1 K, Real.log (2 * Real.sin ((j : ℝ) * (π / N)))

/-- **Reindex/telescope brick.** The shifted grid sum equals a gridPrim
    difference: `(π/N)·Σ_{j=1}^n log(2 sin((k+j)π/N)) = S'(k+n) − S'(k)`. -/
theorem gridPrim_shift {N n k : ℕ} :
    (π / N) * ∑ j ∈ Finset.Icc 1 n,
        Real.log (2 * Real.sin (((k : ℝ) + (j : ℝ)) * (π / N)))
      = gridPrim N (k + n) - gridPrim N k := by
  set g : ℕ → ℝ := fun m => Real.log (2 * Real.sin ((m : ℝ) * (π / N))) with hg
  -- reindex m = k + j
  have hreindex : ∑ j ∈ Finset.Icc 1 n,
        Real.log (2 * Real.sin (((k : ℝ) + (j : ℝ)) * (π / N)))
      = ∑ m ∈ Finset.Icc (k + 1) (k + n), g m := by
    rw [← Finset.map_add_left_Icc 1 n k, Finset.sum_map]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    simp only [addLeftEmbedding_apply, hg]
    push_cast; ring_nf
  -- telescope Icc (k+1) (k+n) = Icc 1 (k+n) \ Icc 1 k
  have htel : ∑ m ∈ Finset.Icc (k + 1) (k + n), g m
      = (∑ m ∈ Finset.Icc 1 (k + n), g m) - (∑ m ∈ Finset.Icc 1 k, g m) := by
    rw [eq_sub_iff_add_eq, add_comm,
        ← Finset.Ico_add_one_right_eq_Icc 1 k, ← Finset.Ico_add_one_right_eq_Icc (k + 1) (k + n),
        ← Finset.Ico_add_one_right_eq_Icc 1 (k + n)]
    exact Finset.sum_Ico_consecutive g (by omega) (by omega)
  rw [hreindex, htel, mul_sub]
  simp only [gridPrim, hg]

end QOU.Knot.WhiteheadSaddle
