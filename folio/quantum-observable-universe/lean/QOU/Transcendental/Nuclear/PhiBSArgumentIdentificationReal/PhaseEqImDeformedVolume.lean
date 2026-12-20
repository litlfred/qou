import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsPureBarEven
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 8 of 10: `phase_eq_im_deformed_volume`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phase_eq_im_deformed_volume
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- **Two-conjecture composition:** `phase (fibreB q₀) (zArg q₀) = A_ω * Im V(u(q₀))`. -/
theorem phase_eq_im_deformed_volume (zArg S : ℝ → ℝ)
    [h : SArgumentIdentification zArg S] [ch : SDeformedVolumeChannel S]
    {q₀ : ℝ} (hq : 1 < q₀) :
    phase (fibreB q₀) (zArg q₀) = ch.A_ω * (ch.V (ch.u q₀)).im := by
  rw [h.readout q₀ hq, ch.S_eq q₀ hq]

end QOU.QBeta.PhiBSArgumentIdentification
