/-
  THE ASSEMBLY, SPECIALISED TO THE KASHAEV VALUES.

  `KashaevWindowAssembly` is stated for abstract `a`, `L`, `B`.  This file
  supplies them:

      a = −π·cot θ_k / N        (positive exactly when `θ_k > π/2`)
      L = log(2 sin θ_k)

  and derives the assembly's per-index hypothesis from step 10's
  `abs_log_kashaevProd_ratio_gaussian`.

  Two things are worth naming.

  **The angular hypotheses are given on ONE interval.**  Step 10 wants
  `1/sin²` and `|cot|` bounded on `uIcc θ_k θ_{k'}`, separately for every `k'`
  in the window.  Asking for them on the single interval
  `[θ_{k−W}, θ_{k+W}]` is enough, since `uIcc` of two of its points lies inside
  it — and it is the only form a caller can actually check.

  **`B` stays abstract.**  It is required only to dominate step 10's per-pair
  bound across the window; computing an explicit maximum is arithmetic in `N`
  and `W` that belongs to the caller.  Lumping it into a closed form would fix
  a particular window scaling into the statement.

  -- Ref: [leitner2026] QOU/Knot/KashaevWindowAssembly.lean
  -- Ref: [leitner2026] QOU/Knot/KashaevRatioExpansion.lean

Archimedean step: T2 abs_sum_kashaevProd_saddle_window_le (the saddle-window sum).
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowAssembly
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowAssembly.AbsSumKashaevProdWindowSubModelLe

namespace QOU.Knot.FigureEightVolume

/-! Archimedean step: T3 `kashaevGaussCoeff_pos`. The remaining 2 statement(s) of this file are one per module in the `KashaevSaddleWindow/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevSaddleWindow.AbsSumKashaevProdSaddleWindowLe` for all of them. -/

open Real _root_.MathlibExt

/-- The Gaussian coefficient at index `k`: `a = −π·cot θ_k / N`. -/
noncomputable def kashaevGaussCoeff (N k : ℕ) : ℝ :=
  -(π * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N)) / (N : ℝ))

/-- The tilt at index `k`: `L = log(2 sin θ_k)`. -/
noncomputable def kashaevTilt (N k : ℕ) : ℝ :=
  Real.log (2 * Real.sin ((k : ℝ) * π / N))

/-- `a > 0` exactly when the angle is past `π/2` — which is where the saddle
`5π/6` lives, and is why the summand is a Gaussian rather than a growing
exponential. -/
theorem kashaevGaussCoeff_pos {N k : ℕ} (hN : 0 < N)
    (hlo : π / 2 < (k : ℝ) * π / N) (hhi : (k : ℝ) * π / N < π) :
    0 < kashaevGaussCoeff N k := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hs : 0 < Real.sin ((k : ℝ) * π / N) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) hhi
  have hc : Real.cos ((k : ℝ) * π / N) < 0 :=
    Real.cos_neg_of_pi_div_two_lt_of_lt hlo (by linarith)
  unfold kashaevGaussCoeff
  have hdiv : Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N) < 0 :=
    div_neg_of_neg_of_pos hc hs
  have hq : π * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))
      / (N : ℝ) < 0 :=
    div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hpi hdiv) hNpos
  linarith


end QOU.Knot.FigureEightVolume
