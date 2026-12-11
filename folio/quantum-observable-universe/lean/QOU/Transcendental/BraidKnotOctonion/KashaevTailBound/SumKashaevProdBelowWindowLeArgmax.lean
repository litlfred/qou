import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.MaxOneKashaevProdLe

/-!
# `KashaevTailBound`, step 21 of 22: `sum_kashaevProd_below_window_le_argmax`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 sum_kashaevProd_below_window_le_argmax
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The below-window region, against the peak.**  Everything below the secant
window costs at most `g_{k*}·(w/N² + w√3N/(πD(D−1)))`, `D = k*−w`.

Both summands are `O(1)`: `w ≤ N` makes the first `≤ 1/N`, and `D ≈ N/6` makes
the second `≈ 36√3/π ≈ 20`.  Stated with `D` explicit rather than collapsed to a
numeral, so no threshold on `N` is smuggled in. -/
theorem sum_kashaevProd_below_window_le_argmax {N w : ℕ} (hN : 6 ≤ N)
    (hw1 : 6 * w ≤ 5 * N) (hw2 : 2 * N ≤ 3 * w) (hwk : w ≤ 5 * N / 6)
    (hD : 2 ≤ 5 * N / 6 - w) :
    ∑ k ∈ Finset.range w, kashaevProd N k
      ≤ kashaevProd N (5 * N / 6)
        * ((w : ℝ) / (N : ℝ) ^ 2
           + (w : ℝ) * (Real.sqrt 3 * (N : ℝ))
             / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))) := by
  have hN0 : N ≠ 0 := by omega
  have hwR : (0 : ℝ) ≤ (w : ℝ) := Nat.cast_nonneg w
  have hmax := max_one_kashaevProd_le hN hw1 hw2 hwk hD
  refine le_trans (QOU.Core.KashaevLevelProduct.sum_levelProd_below_le (n₁ := N / 6)
    (fun j => (kashaevFactor_signs hN0 j).1)
    (fun j _ hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).1 (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).2.1 (by omega) (by omega))) ?_
  calc (w : ℝ) * max 1 (kashaevProd N w)
      ≤ (w : ℝ) * (kashaevProd N (5 * N / 6) / (N : ℝ) ^ 2
          + kashaevProd N (5 * N / 6)
            * (Real.sqrt 3 * (N : ℝ)
               / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)))) :=
        mul_le_mul_of_nonneg_left hmax hwR
    _ = kashaevProd N (5 * N / 6)
        * ((w : ℝ) / (N : ℝ) ^ 2
           + (w : ℝ) * (Real.sqrt 3 * (N : ℝ))
             / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))) := by
        ring

end QOU.Knot.FigureEightVolume
