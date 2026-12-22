import QOU.Core.PolylogStep
import QOU.Transcendental.Realisation.CutRealisation
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries
import Mathlib.Analysis.PSeries

/-!
# QOU.Transcendental.Bridges.Periods.Polylog — the corpus `LiTwo` names the Li₂ cut

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout", and the
family split 20:50Z): the dilogarithm at an algebraic point is a **period**
(`Bridges/Periods/`), with harmonic denominators `1/(k+1)²`.

Human statement: for rational `x` with `|x| ≤ 1` (the cusp `x = ±1` included),
the corpus dilogarithm `QPochhammer.LiTwo x = Σ x^{k+1}/(k+1)²` is the real
point of the located cut of its partial sums, with error at most `2/(n+1)` after
`n` terms (`LiTwo_eq_value`). The tower and the rate are algebraic
(`QOU.Core.PolylogStep`). Mathlib has no polylogarithm, so the corpus
definition is the name being bridged.

Archimedean step: T2 LiTwo_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.Polylog

open QOU.Core.PolylogStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset

/-- The Li₂ series converges absolutely on `|x| ≤ 1`. -/
theorem summable_liTwo (x : ℝ) (hx : |x| ≤ 1) :
    Summable fun k : ℕ => x ^ (k + 1) / ((k : ℝ) + 1) ^ 2 := by
  have hb : Summable fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2 := by
    have := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr one_lt_two)
    simpa using this
  refine Summable.of_norm_bounded hb fun k => ?_
  rw [Real.norm_eq_abs, abs_div, abs_pow, abs_of_pos (by positivity : (0 : ℝ) < ((k : ℝ) + 1) ^ 2)]
  exact div_le_div_of_nonneg_right (pow_le_one₀ (abs_nonneg x) hx) (by positivity)

/-- **Bridge.** For rational `|x| ≤ 1`, `LiTwo x = value (liTwoStep x)`. -/
theorem LiTwo_eq_value (x : ℚ) (hx : |x| ≤ 1) :
    QPochhammer.LiTwo x = value (liTwoStep x hx) := by
  have hx' : |(x : ℝ)| ≤ 1 := by exact_mod_cast hx
  have hlim := (summable_liTwo x hx').hasSum.tendsto_sum_nat
  have h3 := tendsto_realise (liTwoStep x hx)
  have h4 : (fun n => ((liTwoStep x hx).realStage n : ℝ)) =
      fun n => ∑ k ∈ range n, (x : ℝ) ^ (k + 1) / ((k : ℝ) + 1) ^ 2 := by
    funext n
    rw [liTwoStep, liStep_realStage]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [liCoeff]
    push_cast
    ring
  rw [h4] at h3
  exact tendsto_nhds_unique hlim h3

end QOU.Transcendental.Bridges.Periods.Polylog
