import QOU.Transcendental.MassTheory.HyperbolicMetric.NormDerivReverse
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# `HyperbolicMetric`, step 8 of 35: `pathLenH_reverse`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pathLenH_reverse
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Reverse path length preservation** — the reversed path has the same
hyperbolic length as the original.  The integrand at `t` is the original's
integrand at `1 − t` (`norm_deriv_reverse` for the numerator; the height is
`γ(1−t)_z` on both sides), and the reflection change of variables closes it. -/
theorem pathLenH_reverse {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y) :
    pathLenH (fun s => γ (1 - s)) 0 1 = pathLenH γ 0 1 := by
  unfold pathLenH
  rw [reflect_lintegral_Icc (fun s => ENNReal.ofReal (‖deriv γ s‖ / (γ s) 2))]
  refine setLIntegral_congr_fun measurableSet_Icc (fun t ht => ?_)
  show ENNReal.ofReal (‖deriv (fun s => γ (1 - s)) t‖ / (γ (1 - t)) 2)
     = ENNReal.ofReal (‖deriv γ (1 - t)‖ / (γ (1 - t)) 2)
  rw [norm_deriv_reverse hγ ht]


end QOU.Archimedean.HyperbolicMetric
