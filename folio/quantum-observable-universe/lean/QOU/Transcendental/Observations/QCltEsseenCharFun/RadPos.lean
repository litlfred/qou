import QOU.Transcendental.Observations.QCltEsseenCharFun.AbsCcLe
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 6 of 14: `rad_pos`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rad_pos
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Bound

variable {N D A : ℝ}


theorem rad_pos (hD : 0 < D) (hA : 0 < A) : 0 < rad D A := by unfold rad; positivity

/-- The complex power series `Σ (κ_n/n!) zⁿ`. -/
noncomputable def ser (μ : Measure ℝ) : FormalMultilinearSeries ℂ ℂ ℂ :=
  FormalMultilinearSeries.ofScalars ℂ (fun n => (cc μ n : ℂ))


end Bound
end QOU.Observations.QCltEsseenCharFun
