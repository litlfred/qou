import QOU.Transcendental.MassTheory.HyperbolicMetric.AdmissiblePathComp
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
# `HyperbolicMetric`, step 13 of 35: `pathLenH_comp`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pathLenH_comp
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal
namespace IsDHIsometry
variable {φ : E → E} (h : IsDHIsometry φ)
include h

/-- `φ` preserves hyperbolic path length: `len (φ∘γ) = len γ` — the integral of
the pointwise-preserved speed. -/
theorem pathLenH_comp {γ : ℝ → E}
    (hdiff : ∀ t ∈ Set.Icc (0 : ℝ) 1, DifferentiableAt ℝ γ t)
    (hmem : ∀ t ∈ Set.Icc (0 : ℝ) 1, γ t ∈ upperH) :
    pathLenH (φ ∘ γ) 0 1 = pathLenH γ 0 1 := by
  unfold pathLenH
  refine setLIntegral_congr_fun measurableSet_Icc (fun t ht => ?_)
  rw [h.speed_comp hdiff hmem ht]

end IsDHIsometry

end QOU.Archimedean.HyperbolicMetric
