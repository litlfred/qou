import QOU.Transcendental.MassTheory.HyperbolicMetric.SpeedComp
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
# `HyperbolicMetric`, step 12 of 35: `admissiblePath_comp`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 admissiblePath_comp
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal
namespace IsDHIsometry
variable {φ : E → E} (h : IsDHIsometry φ)
include h

/-- The image of an admissible path under `φ` is admissible (endpoints move by
`φ`, `H³` is preserved, differentiability is by the chain rule). -/
theorem admissiblePath_comp {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y) :
    AdmissiblePath (φ ∘ γ) (φ x) (φ y) where
  source := by show φ (γ 0) = φ x; rw [hγ.source]
  target := by show φ (γ 1) = φ y; rw [hγ.target]
  mem := fun t ht => h.maps (hγ.mem t ht)
  diff := fun t ht =>
    ((h.hderiv _ (hγ.mem t ht)).comp_hasDerivAt t (hγ.diff t ht).hasDerivAt).differentiableAt

end IsDHIsometry

end QOU.Archimedean.HyperbolicMetric
