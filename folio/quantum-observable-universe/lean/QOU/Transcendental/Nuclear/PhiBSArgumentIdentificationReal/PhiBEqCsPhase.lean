import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.PhaseEqImDeformedVolume
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 9 of 10: `phiB_eq_cs_phase`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phiB_eq_cs_phase
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- **Unimodular Chern–Simons phase readout:**
`phiB (fibreB q₀) (zArg q₀) = e^{i · A_ω · Im V(u(q₀))}`. -/
theorem phiB_eq_cs_phase (zArg S : ℝ → ℝ)
    [SArgumentIdentification zArg S] [ch : SDeformedVolumeChannel S]
    {q₀ : ℝ} (hq : 1 < q₀) :
    phiB (fibreB q₀) (zArg q₀)
      = Complex.exp (Complex.ofReal (ch.A_ω * (ch.V (ch.u q₀)).im) * Complex.I) := by
  rw [readout_phiB (zArg := zArg) (S := S) hq, ch.S_eq q₀ hq]

end QOU.QBeta.PhiBSArgumentIdentification
