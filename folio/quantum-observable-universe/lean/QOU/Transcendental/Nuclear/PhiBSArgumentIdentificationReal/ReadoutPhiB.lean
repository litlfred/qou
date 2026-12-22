import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ToExponentMatch
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 5 of 10: `readout_phiB`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 readout_phiB
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- **Unimodular readout form:** `phiB (fibreB q₀) (zArg q₀) = e^{i S(q₀)}`. -/
theorem readout_phiB {zArg S : ℝ → ℝ} [h : SArgumentIdentification zArg S]
    {q₀ : ℝ} (hq : 1 < q₀) :
    phiB (fibreB q₀) (zArg q₀)
      = Complex.exp (Complex.ofReal (S q₀) * Complex.I) := by
  unfold phiB
  rw [h.readout q₀ hq]

end QOU.QBeta.PhiBSArgumentIdentification
