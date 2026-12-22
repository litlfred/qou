import QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly.ExpLogSumBAddLogEqOne
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum.EnvelopeValue
import QOU.Transcendental.MassTheory.BranchIntegerPinning
import QOU.Transcendental.MathlibExt.ConstantOffOnePoint
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.RestrictScalars

/-!
# `FiveTwoEnvelopeAssembly`, step 4 of 5: `branchDiff_eq_zero_of_continuousOn`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 branchDiff_eq_zero_of_continuousOn
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex Set


/-- **The pinning, reduced to `hcont`.** Given that the branch difference is
continuous on `[a,b]` and vanishes at `a`, and that its exponential is `1`
throughout — which the two lemmas above supply from Vieta — it vanishes
identically.

This is `eq_zero_of_continuousOn_of_exp_eq_one` with its algebraic input
discharged: **only continuity is left**. -/
theorem branchDiff_eq_zero_of_continuousOn {G : ℝ → ℂ} {a b φ : ℝ}
    (hφ : φ ∈ Icc a b) (hcont : ContinuousOn G (Icc a b))
    (hexp : ∀ s ∈ Icc a b, Complex.exp (G s) = 1) (h0 : G a = 0) :
    G φ = 0 :=
  QOU.Archimedean.eq_zero_of_continuousOn_of_exp_eq_one hφ hcont hexp h0


end QOU.QBeta.FiveTwoDeformedSaddle
