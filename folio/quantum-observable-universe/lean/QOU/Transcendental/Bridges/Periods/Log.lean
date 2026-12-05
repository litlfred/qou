import QOU.Core.OddPowerStep
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# QOU.Transcendental.Bridges.Periods.Log — `Real.log` names the artanh cut

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout", and the
family split 20:50Z): a naming bridge, isolated in `QOU/Transcendental/Bridges/`.
`log` of an algebraic number is a **period** (`Bridges/Periods/`): its tower has
harmonic denominators `1/(2k+1)`. The governing conjecture of this family is
Grothendieck–Kontsevich–Zagier; Baker's theorem is the proved case for linear
forms in logarithms. Neither is used here.

Human statements:
* for rational `y` with `y² < 1`, `log((1+y)/(1−y))` is the real point of the
  located cut of `Σ_{k<n} 2y^{2k+1}/(2k+1)` (`log_div_eq_value`);
* for rational `a > 0`, `Real.log a = value (logStep a)`, the same tower at
  `y = (a−1)/(a+1)` (`log_eq_value`), with error at most
  `2|y|^{2n+1}/(1 − y²)` after `n` terms.

The tower and the rate are algebraic (`QOU.Core.OddPowerStep`); this file only
compares two limits of one rational sequence.

Archimedean step: T2 log_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.Log

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset

/-- **Bridge (artanh form).** For rational `y` with `y² < 1`,
`log((1+y)/(1−y)) = value (artanhStep y)`. -/
theorem log_div_eq_value (y : ℚ) (hy : y ^ 2 < 1) :
    Real.log ((1 + y) / (1 - y)) = value (artanhStep y hy) := by
  have hy' : |(y : ℝ)| < 1 := by
    rw [← sq_lt_one_iff_abs_lt_one]; exact_mod_cast hy
  have h1 : (0 : ℝ) < 1 + y := by linarith [neg_abs_le (y : ℝ)]
  have h2 : (0 : ℝ) < 1 - y := by linarith [le_abs_self (y : ℝ)]
  have hs := Real.hasSum_log_sub_log_of_abs_lt_one hy'
  rw [← Real.log_div h1.ne' h2.ne'] at hs
  have hlim := hs.tendsto_sum_nat
  have h3 := tendsto_realise (artanhStep y hy)
  have h4 : (fun n => ((artanhStep y hy).realStage n : ℝ)) =
      fun n => ∑ k ∈ range n, (2 : ℝ) * (1 / (2 * k + 1)) * (y : ℝ) ^ (2 * k + 1) := by
    funext n
    rw [artanhStep, oddStep_realStage]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [artanhCoeff]
    push_cast
    ring
  rw [h4] at h3
  exact tendsto_nhds_unique hlim h3

/-- **Bridge.** For rational `a > 0`, `Real.log a = value (logStep a)`. -/
theorem log_eq_value (a : ℚ) (ha : 0 < a) : Real.log a = value (logStep a ha) := by
  rw [logStep, ← log_div_eq_value]
  congr 1
  have h1 : (a : ℝ) + 1 ≠ 0 := by have : (0 : ℝ) < a := by exact_mod_cast ha
                                  linarith
  rw [logPoint]
  push_cast
  field_simp
  ring

end QOU.Transcendental.Bridges.Periods.Log
