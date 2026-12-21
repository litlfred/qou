/-
  THE ASSEMBLY: the Kashaev window sum against the Gaussian closed form.

      | ∑_{|k'−k|≤W} g_{k'}  −  g_k·e^{L²/a}√(π/a) |
          ≤  g_k·( (e^B − 1)(e^{L²/a}√(π/a) + E)  +  E )

  with `E` the window error of `GaussianWindowSum` and `B` the uniform error of
  step 10's ratio expansion.  Everything on the right vanishes relative to the
  main term exactly when `B → 0` and `E/√(π/a) → 0`, which is what steps 10 and
  13 established.

  Three ingredients meet:

    * step 11 (`sum_kashaevProd_window_sandwich`) — the window sum against the
      MODEL sum `∑ e^{T}`, to within `e^{±B}`;
    * step 14 (`sum_Icc_shift_int`) — the model sum reindexed from a `ℕ`-window
      around `k` to a `ℤ`-window around `0`;
    * step 14 (`abs_sum_Icc_tilted_sub_le`) — the reindexed model sum against
      the closed form.

  `a`, `L`, `B` are parameters, not the Kashaev values.  The hypothesis is
  exactly what `abs_log_kashaevProd_ratio_gaussian` delivers, so specialising is
  a matter of supplying `a = π|cot θ_k|/N` and `L = log(2 sin θ_k)` — but the
  assembly itself has no knot in it.

  -- Ref: [leitner2026] QOU/Knot/KashaevWindowSum.lean
  -- Ref: [leitner2026] QOU/MathlibExt/GaussianWindowSum.lean
-/
import BraidKnotOctonion.KashaevWindowIndex
import QOU.Transcendental.MathlibExt.GaussianWindowSumReal
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum.SumKashaevProdWindowSandwich

/-!
# KashaevWindowAssembly

Symmetric Gaussian window assembly for the Kashaev saddle sum.

Archimedean step: T3 `sum_window_model_eq`. The remaining 1 statement(s) of this file are one per module in the `KashaevWindowAssembly/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevWindowAssembly.AbsSumKashaevProdWindowSubModelLe` for all of them.

-/

namespace QOU.Knot.FigureEightVolume

open Real MathlibExt

/-- The window error of `abs_sum_Icc_tilted_sub_le`, named. -/
noncomputable def gaussWindowErr (a L : ℝ) (W : ℕ) : ℝ :=
  Real.exp (L ^ 2 / a)
    * (Real.sqrt (π / a)
         * (2 * Real.exp (-(π ^ 2 / a)) / (1 - Real.exp (-(π ^ 2 / a))))
       + Real.exp (a * (L / a) ^ 2)
         * Real.exp (-a * ((W : ℝ) + 1) ^ 2 / 4)
         * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4))))

/-- Inside a symmetric window that does not run off the bottom of `ℕ`, the
shifted index casts back to the offset.  Without `W ≤ k` this is false —
`Int.toNat` clamps — which is exactly what `sum_Icc_shift_int` needs it for. -/
theorem cast_toNat_shift_sub {W k : ℕ} (hW : W ≤ k) {n : ℤ}
    (hn : n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ)) :
    ((((k : ℤ) + n).toNat : ℕ) : ℝ) - (k : ℝ) = (n : ℝ) := by
  rw [Finset.mem_Icc] at hn
  have hnn : (0 : ℤ) ≤ (k : ℤ) + n := by omega
  have htn : ((((k : ℤ) + n).toNat : ℕ) : ℤ) = (k : ℤ) + n := Int.toNat_of_nonneg hnn
  have hcast : ((((k : ℤ) + n).toNat : ℕ) : ℝ)
      = (((((k : ℤ) + n).toNat : ℕ) : ℤ) : ℝ) := by push_cast; ring
  rw [hcast, htn]
  push_cast
  ring

/-- **The model sum, reindexed.**  Both `∑ e^{T}` over the `ℕ`-window and
`∑ e^{−an²+2Ln}` over the `ℤ`-window are the same number. -/
theorem sum_window_model_eq {W k : ℕ} (hW : W ≤ k) (a L : ℝ) :
    (∑ k' ∈ Finset.Icc (k - W) (k + W),
        Real.exp (-a * ((k' : ℝ) - (k : ℝ)) ^ 2 + 2 * L * ((k' : ℝ) - (k : ℝ))))
      = ∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ),
          Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ)) := by
  rw [sum_Icc_shift_int hW
    (fun j => Real.exp (-a * ((j : ℝ) - (k : ℝ)) ^ 2 + 2 * L * ((j : ℝ) - (k : ℝ))))]
  refine Finset.sum_congr rfl fun n hn => ?_
  rw [cast_toNat_shift_sub hW hn]


end QOU.Knot.FigureEightVolume
