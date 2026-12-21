import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.HasDerivAtDeformedVPath
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

/-!
# `FiveTwoEnvelopeWiring`, step 5 of 10: `hasDerivAt_deformedV_envelope`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_deformedV_envelope
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt


/-- **The envelope collapse.** With `∂V/∂y = 0`, the `Y′` term dies and the total
derivative is the `x`-part alone — whatever `Y′` happens to be. This is why the
argument needs only that the roots are *differentiable*. -/
theorem hasDerivAt_deformedV_envelope {X Y : ℝ → ℂ} {X' Y' : ℂ} {s : ℝ}
    (hX : HasDerivAt X X' s) (hY : HasDerivAt Y Y' s)
    (hx0 : X s ≠ 0) (hy0 : Y s ≠ 0)
    (hc₁ : Y s ∈ notCut) (hc₂ : X s * Y s ∈ notCut) (hc₃ : Y s / X s ∈ notCut)
    (hn₂ : X s * Y s ≠ 0) (hn₃ : Y s / X s ≠ 0)
    (hlogd : HasDerivAt (fun u => Complex.log (-Y u)) (Y' / Y s) s)
    (hsaddle : dVdy (X s) (Y s) = 0) :
    HasDerivAt (fun u => deformedV (X u, Y u)) (dVdx (X s) (Y s) * X') s := by
  have h := hasDerivAt_deformedV_path hX hY hx0 hy0 hc₁ hc₂ hc₃ hn₂ hn₃ hlogd
  rwa [hsaddle, zero_mul, add_zero] at h


end QOU.QBeta.FiveTwoDeformedSaddle
