import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.HasDerivAtRe
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

/-!
# `FiveTwoEnvelopeWiring`, step 7 of 10: `hasDerivAt_re_deformedV_envelope`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_re_deformedV_envelope
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt


/-- **The envelope collapse for `Re V` — the one the transport uses.**

The hypothesis is not `∂V/∂y = 0` but the weaker `Re(∂V/∂y · y′) = 0`, which is
what actually holds at all three roots: at the two non-real ones `∂V/∂y` is `0`
outright, and at the positive real root `t` it is `2πi/t`, so `∂V/∂y · t′` is
purely imaginary because `t` and `t′` are real. See the module docstring — the
stronger hypothesis is false at that root, as proved algebraically by
`exists_int_dVdy_mul` (`dVdy (e^{iφ}) t * t = 2πi ≠ 0` on `t ∈ (0, 1)`). -/
theorem hasDerivAt_re_deformedV_envelope {X Y : ℝ → ℂ} {X' Y' : ℂ} {s : ℝ}
    (hX : HasDerivAt X X' s) (hY : HasDerivAt Y Y' s)
    (hx0 : X s ≠ 0) (hy0 : Y s ≠ 0)
    (hc₁ : Y s ∈ notCut) (hc₂ : X s * Y s ∈ notCut) (hc₃ : Y s / X s ∈ notCut)
    (hn₂ : X s * Y s ≠ 0) (hn₃ : Y s / X s ≠ 0)
    (hlogd : HasDerivAt (fun u => Complex.log (-Y u)) (Y' / Y s) s)
    (himag : (dVdy (X s) (Y s) * Y').re = 0) :
    HasDerivAt (fun u => (deformedV (X u, Y u)).re) ((dVdx (X s) (Y s) * X').re) s := by
  have h := hasDerivAt_re (hasDerivAt_deformedV_path hX hY hx0 hy0 hc₁ hc₂ hc₃ hn₂ hn₃ hlogd)
  rwa [Complex.add_re, himag, add_zero] at h


end QOU.QBeta.FiveTwoDeformedSaddle
