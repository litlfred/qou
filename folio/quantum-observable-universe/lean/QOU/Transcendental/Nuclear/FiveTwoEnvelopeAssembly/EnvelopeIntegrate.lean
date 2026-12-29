import QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly.BranchDiffEqZeroOfContinuousOn
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum.EnvelopeValue
import QOU.Transcendental.MassTheory.BranchIntegerPinning
import QOU.Transcendental.MathlibExt.ConstantOffOnePoint
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.FDeriv.RestrictScalars

/-!
# `FiveTwoEnvelopeAssembly`, step 5 of 5: `envelope_integrate`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 envelope_integrate
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex Set


/-! ### 3. The gluing -/

/-- **From `S′ = 2φ` off one point to `S φ = S 0 + φ²`.**

`constant_of_hasDerivWithinAt_zero_off_point` applied to `φ ↦ S φ − φ²`. The one
exceptional point is `φ₀`, where the discriminant vanishes
(`exists_unit_circle_disc_zero`) and no differentiable root labelling exists.

At `b = π` this is `S(π) − S(0) = π²`, which is what the transport wants. -/
theorem envelope_integrate {S : ℝ → ℝ} {b c : ℝ}
    (hcont : ContinuousOn S (Icc 0 b))
    (hderiv : ∀ φ ∈ Ico 0 b, φ ≠ c → HasDerivWithinAt S (2 * φ) (Ici φ) φ) :
    ∀ φ ∈ Icc 0 b, S φ = S 0 + φ ^ 2 := by
  have key := ConstantOffOnePoint.constant_of_hasDerivWithinAt_zero_off_point
    (f := fun φ => S φ - φ ^ 2) (a := 0) (b := b) (c := c)
    (by
      exact hcont.sub ((continuous_pow 2).continuousOn))
    (by
      intro φ hφ hne
      have hsq : HasDerivWithinAt (fun s : ℝ => s ^ 2) (2 * φ) (Ici φ) φ := by
        simpa using ((hasDerivAt_pow 2 φ).hasDerivWithinAt (s := Ici φ))
      simpa [Pi.sub_def] using (hderiv φ hφ hne).sub hsq)
  intro φ hφ
  have := key φ hφ
  linarith [this]


end QOU.QBeta.FiveTwoDeformedSaddle
