import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.CellDefectBounds
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 10 of 10: `smooth_defect_squeeze`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 smooth_defect_squeeze
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **L4-1c(ii) — the smooth half is squeezed (sorry-free).**  Telescoping
    the per-cell bounds:

        h·( φ_ext(n) − log 2 )  ≤  Σ_{i<n} ∫_{cell_i} (φ(x_{i+1}) − φ(u)) du  ≤  0,

    an `O(h)` two-sided bound obtained with **no derivative estimate** — only
    antitonicity of `φ` and the `sin u ≤ u` ceiling.  Together with the exact
    singular telescope (L4-1c(i)) and Stirling (L4-1b) this closes the
    ingredient list for the second-order log-sine expansion. -/
theorem smooth_defect_squeeze {h : ℝ} (hh : 0 < h) {n : ℕ}
    (hnπ : (n : ℝ) * h < π) :
    h * (phiExt h n - Real.log 2)
      ≤ ∑ i ∈ Finset.range n,
          (∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
            (phi (((i : ℝ) + 1) * h) - phi u))
    ∧ ∑ i ∈ Finset.range n,
        (∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
          (phi (((i : ℝ) + 1) * h) - phi u)) ≤ 0 := by
  constructor
  · have hlow : ∀ i ∈ Finset.range n,
        h * (phiExt h (i + 1) - phiExt h i)
          ≤ ∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (phi (((i : ℝ) + 1) * h) - phi u) := by
      intro i hi
      exact (cell_defect_bounds hh (Finset.mem_range.mp hi) hnπ).1
    have hsum := Finset.sum_le_sum hlow
    have htel : ∑ i ∈ Finset.range n, h * (phiExt h (i + 1) - phiExt h i)
        = h * (phiExt h n - Real.log 2) := by
      rw [← Finset.mul_sum, Finset.sum_range_sub (fun j => phiExt h j),
        phiExt_zero]
    linarith [hsum, htel.symm.le, htel.le]
  · refine Finset.sum_nonpos fun i hi => ?_
    exact (cell_defect_bounds hh (Finset.mem_range.mp hi) hnπ).2

end QOU.Knot.FigureEightVolume
