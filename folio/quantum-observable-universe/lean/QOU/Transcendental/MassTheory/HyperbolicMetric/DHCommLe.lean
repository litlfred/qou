import QOU.Transcendental.MassTheory.HyperbolicMetric.PathLenHReverse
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
# `HyperbolicMetric`, step 9 of 35: `dH_comm_le`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_comm_le
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **`dH x y ≤ dH y x`** — each admissible `δ : y → x` reverses to an admissible
`x → y` path of equal length. -/
theorem dH_comm_le (x y : E) : dH x y ≤ dH y x := by
  refine le_iInf₂ (fun δ hδ => ?_)
  calc dH x y ≤ pathLenH (fun s => δ (1 - s)) 0 1 := dH_le_pathLenH (reverse_admissible hδ)
    _ = pathLenH δ 0 1 := pathLenH_reverse hδ


end QOU.Archimedean.HyperbolicMetric
