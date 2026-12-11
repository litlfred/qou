import QOU.Transcendental.MathlibExt.Polylog.Basic.AnalyticAtPolylog
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Core.PolylogTermAlgebra
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `Basic`, step 20 of 36: `hasDerivAt_polylog_tsum`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_polylog_tsum
-/

namespace Polylog
open Complex

/-! ### The derivative law `z · Li_s' = Li_{s-1}` -/

/-- Termwise differentiated series converges on the open disc:
`Li_s'(z) = ∑_{n ≥ 0} (n+1) zⁿ / (n+1)^s` for `‖z‖ < 1`. -/
theorem hasDerivAt_polylog_tsum (s : ℕ) {z : ℂ} (hz : ‖z‖ < 1) :
    HasDerivAt (polylog s)
      (∑' n : ℕ, ((n + 1 : ℕ) : ℂ) * z ^ n / ((n + 1 : ℕ) : ℂ) ^ s) z := by
  set r : ℝ := (1 + ‖z‖) / 2 with hr
  have hr1 : r < 1 := by rw [hr]; linarith
  have hzr : ‖z‖ < r := by rw [hr]; linarith
  have hr0 : 0 ≤ r := (norm_nonneg z).trans hzr.le
  have hrn : ‖r‖ < 1 := by rwa [Real.norm_eq_abs, abs_of_nonneg hr0]
  have hu : Summable fun n : ℕ => ((n + 1 : ℕ) : ℝ) * r ^ n := by
    have := (hasSum_coe_mul_geometric_of_norm_lt_one hrn).summable.add
      (summable_geometric_of_lt_one hr0 hr1)
    refine this.congr fun n => ?_
    push_cast; ring
  have key := hasDerivAt_tsum_of_isPreconnected (u := fun n : ℕ => ((n + 1 : ℕ) : ℝ) * r ^ n)
    (g := fun n y => term s y n)
    (g' := fun n y => ((n + 1 : ℕ) : ℂ) * y ^ n / ((n + 1 : ℕ) : ℂ) ^ s)
    (t := Metric.ball (0 : ℂ) r) (y₀ := 0) (y := z) hu Metric.isOpen_ball
    (convex_ball (0 : ℂ) r).isPreconnected ?_ ?_ (Metric.mem_ball_self ((norm_nonneg z).trans_lt hzr))
    ?_ (by rwa [mem_ball_zero_iff])
  · exact key
  · intro n y _
    have := (hasDerivAt_pow (n + 1) y).div_const (((n + 1 : ℕ) : ℂ) ^ s)
    simpa [term] using this
  · intro n y hy
    rw [mem_ball_zero_iff] at hy
    rw [norm_div, norm_mul, norm_pow, norm_pow, Complex.norm_natCast]
    calc ((n + 1 : ℕ) : ℝ) * ‖y‖ ^ n / ((n + 1 : ℕ) : ℝ) ^ s
        ≤ ((n + 1 : ℕ) : ℝ) * ‖y‖ ^ n :=
          div_le_self (by positivity) (one_le_succ_pow s n)
      _ ≤ ((n + 1 : ℕ) : ℝ) * r ^ n := by gcongr
  · simpa [term] using (summable_zero : Summable fun _ : ℕ => (0 : ℂ))

end Polylog
