import QOU.Transcendental.MassTheory.HyperbolicMetric.ReflectLintegralIcc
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
# `HyperbolicMetric`, step 6 of 35: `reverse_admissible`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reverse_admissible
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- The reverse path `t ↦ γ(1−t)` of an admissible `γ : x → y` is admissible from
`y` to `x` (endpoints swap; `H³` and differentiability are preserved because
`1 − t ∈ [0,1]` whenever `t ∈ [0,1]`). -/
theorem reverse_admissible {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y) :
    AdmissiblePath (fun t => γ (1 - t)) y x where
  source := by show γ (1 - 0) = y; simpa using hγ.target
  target := by show γ (1 - 1) = x; simpa using hγ.source
  mem := fun t ht => hγ.mem (1 - t) ⟨by linarith [ht.2], by linarith [ht.1]⟩
  diff := fun t ht => by
    have h1 : DifferentiableAt ℝ (fun s : ℝ => 1 - s) t :=
      (differentiableAt_const (1 : ℝ)).sub differentiableAt_id
    exact (hγ.diff (1 - t) ⟨by linarith [ht.2], by linarith [ht.1]⟩).comp t h1


end QOU.Archimedean.HyperbolicMetric
