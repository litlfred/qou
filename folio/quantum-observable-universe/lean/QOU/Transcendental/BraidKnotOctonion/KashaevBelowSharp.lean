/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.MaxOneKashaevProdLe
import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.KashaevProdLeftTail

/-!
# The region below the secant window, with Gaussian decay

`sum_kashaevProd_below_window_le_argmax` bounds `∑_{k<w} g_k` by `g_{k*}` times a quantity of size
`O(1)`, which costs `O(N^{−1/2})` relative to the leading term and would swamp a `1/N` cut. Here the
same monotonicity (`sum_levelProd_below_le`: `∑_{k<w} g_k ≤ w·max(1, g_w)`) is combined with the
left-tail bound at `w` itself (`kashaevProd_left_tail`, `D = 5N/6 − w`):

  `∑_{k<w} g_k ≤ w·(1 + g_{k*}·e^{−πD(D−1)/(√3N)})`,

and with `w ≈ 2N/3`, `D ≈ N/6` the exponential is `e^{−πN/(36√3)}`. Stage 4 of the 4₁ `1/N` cut.

Archimedean step: T3 sum_kashaevProd_below_le_sharp
-/

namespace QOU.Knot.FigureEightVolume
open Real

theorem sum_kashaevProd_below_le_sharp {N w : ℕ} (hN : 6 ≤ N)
    (hw2 : 2 * N ≤ 3 * w) (hwk : w ≤ 5 * N / 6) :
    ∑ k ∈ Finset.range w, kashaevProd N k
      ≤ (w : ℝ) * (1 + kashaevProd N (5 * N / 6)
          * Real.exp (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
              / (Real.sqrt 3 * (N : ℝ))))) := by
  have hN0 : N ≠ 0 := by omega
  have hwR : (0 : ℝ) ≤ (w : ℝ) := Nat.cast_nonneg w
  refine le_trans (QOU.Core.KashaevLevelProduct.sum_levelProd_below_le (n₁ := N / 6)
    (fun j => (kashaevFactor_signs hN0 j).1)
    (fun j _ hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).1 (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).2.1 (by omega) (by omega))) ?_
  refine mul_le_mul_of_nonneg_left ?_ hwR
  have hlt := kashaevProd_left_tail (N := N) (b := 5 * N / 6) hN0 (by omega)
    (5 * N / 6 - w) (by omega) (by omega)
  have heq : 5 * N / 6 - (5 * N / 6 - w) = w := by omega
  rw [heq] at hlt
  have h1 : (1 : ℝ) ≤ 1 + kashaevProd N (5 * N / 6)
      * Real.exp (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
              / (Real.sqrt 3 * (N : ℝ)))) := by
    have := kashaevProd_nonneg N (5 * N / 6)
    have := Real.exp_pos (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
              / (Real.sqrt 3 * (N : ℝ))))
    nlinarith
  have hdef : kashaevProd N w = QOU.Core.KashaevLevelProduct.levelProd (kashaevFactor N) w := rfl
  exact max_le h1 (by rw [← hdef]; linarith [hlt])

end QOU.Knot.FigureEightVolume
