import QOU.Transcendental.MassTheory.HyperbolicMetric.PathLenHComp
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
# `HyperbolicMetric`, step 14 of 35: `dH_le`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_le
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal
namespace IsDHIsometry
variable {φ : E → E} (h : IsDHIsometry φ)
include h

/-- **`dH (φ x) (φ y) ≤ dH x y`** — for each admissible `γ`, `φ∘γ` is admissible
with equal length. -/
theorem dH_le {x y : E} : dH (φ x) (φ y) ≤ dH x y := by
  refine le_iInf₂ fun γ hγ => ?_
  calc dH (φ x) (φ y) ≤ pathLenH (φ ∘ γ) 0 1 :=
        dH_le_pathLenH (h.admissiblePath_comp hγ)
    _ = pathLenH γ 0 1 := h.pathLenH_comp hγ.diff hγ.mem

end IsDHIsometry

end QOU.Archimedean.HyperbolicMetric
