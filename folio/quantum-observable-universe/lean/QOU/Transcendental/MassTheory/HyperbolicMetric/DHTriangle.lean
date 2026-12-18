import QOU.Transcendental.MassTheory.HyperbolicMetric.PathLenHConcat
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
# `HyperbolicMetric`, step 30 of 35: `dH_triangle`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_triangle
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Triangle inequality** `dH x z ≤ dH x y + dH y z`.  DERIVED via the
zero-speed reparametrised concatenation: the concatenation of an admissible
`x → y` path and an admissible `y → z` path is admissible `x → z` and has
hyperbolic length the sum of the two, so the infimum is subadditive. -/
theorem dH_triangle (x y z : E) : dH x z ≤ dH x y + dH y z := by
  refine ENNReal.le_iInf₂_add_iInf₂ (fun γ hγ δ hδ => ?_)
  calc dH x z ≤ pathLenH (concat γ δ) 0 1 := dH_le_pathLenH (concat_admissible hγ hδ)
    _ = pathLenH γ 0 1 + pathLenH δ 0 1 := pathLenH_concat hγ hδ


end QOU.Archimedean.HyperbolicMetric
