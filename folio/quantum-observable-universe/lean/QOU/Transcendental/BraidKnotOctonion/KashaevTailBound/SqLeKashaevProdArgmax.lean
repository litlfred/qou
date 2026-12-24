import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.SumKashaevProdLeftWindowLe

/-!
# `KashaevTailBound`, step 11 of 22: `sq_le_kashaevProd_argmax`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 sq_le_kashaevProd_argmax
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Part 6 — the region below the secant window

`sum_kashaevProd_left_window_le` reaches down only to `θ = 2π/3`; below that the
secant is no longer valid.  What is there instead is the DOWN–UP–DOWN shape:
the sequence falls on `[0, ⌊N/6⌋]` and rises on `[⌈N/6⌉, w]`, so every term is
dominated by one of the two ENDS of that stretch.  No analysis is needed, only
the monotonicity runs from `KashaevArgmax`. -/

/-! The below-window bound `∑_{k<w} g_k ≤ w·max 1 g_w` and the distance reindex
are `Core.KashaevLevelProduct.sum_levelProd_below_le` and
`sum_Icc_eq_sum_range_reflect` (the Real copies `kashaevProd_le_max_of_le`,
`sum_kashaevProd_below_window_le`, `sum_kashaevProd_Icc_eq` were retired with a
Recycle Bin copy, owner card 2026-12-04 23:26Z). -/

/-- `N² ≤ kashaevProd N ⌊5N/6⌋` — the peak dominates the exact endpoint value
`kashaevProd N (N−1) = N²`.  Sharper than `1 ≤ g_{k*}`, and it
is what makes the `k ≤ N/6` terms (each `≤ 1`) negligible against the peak. -/
theorem sq_le_kashaevProd_argmax {N : ℕ} (hN : 6 ≤ N) :
    ((N : ℝ)) ^ 2 ≤ kashaevProd N (5 * N / 6) := by
  have hN0 : N ≠ 0 := by omega
  have hks : 5 * N / 6 < N := by
    rw [Nat.div_lt_iff_lt_mul (by norm_num)]; omega
  have hdiv := Nat.div_add_mod (5 * N) 6
  have hmod : 5 * N % 6 < 6 := Nat.mod_lt _ (by norm_num)
  have hfall : kashaevProd N (N - 1) ≤ kashaevProd N (5 * N / 6) := by
    exact QOU.Core.KashaevLevelProduct.levelProd_le_of_falling
      (fun j => (kashaevFactor_signs hN0 j).1) (by omega)
      fun j hj1 hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).2.2 (by omega)
  rwa [kashaevProd_endpoint hN0] at hfall

end QOU.Knot.FigureEightVolume
