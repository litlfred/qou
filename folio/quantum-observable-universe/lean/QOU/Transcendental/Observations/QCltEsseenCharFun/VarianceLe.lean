import QOU.Transcendental.Observations.QCltEsseenCharFun.ComplexMGFEqExpQuad
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 13 of 14: `variance_le`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 variance_le
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Identity

open Complex
variable {N D A : ℝ}


/-- The variance is at most `2NDA²` (the `r = 2` case of the cumulant bound). -/
theorem variance_le [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (hcent : ∫ x, x ∂μ = 0)
    (hcum : UniformCumulantBound μ N D A) : variance id μ ≤ 2 * N * D * A ^ 2 := by
  have h := hcum 2 le_rfl
  have h2 := cc_two hexp hcent
  rw [cc] at h2
  have : cumulant μ 2 = variance id μ := by
    have := h2; norm_num [Nat.factorial] at this; linarith
  rw [this] at h
  norm_num at h
  linarith [le_abs_self (variance id μ)]

/-- The Berry–Esseen constant of the characteristic-function bound:
`C₀ = (N/D)·(2eDA/σ)³`, `σ = √Var`. -/
noncomputable def C0 (μ : Measure ℝ) (N D A : ℝ) : ℝ :=
  N / D * (2 * Real.exp 1 * D * A / √(variance id μ)) ^ 3


end Identity
end QOU.Observations.QCltEsseenCharFun
