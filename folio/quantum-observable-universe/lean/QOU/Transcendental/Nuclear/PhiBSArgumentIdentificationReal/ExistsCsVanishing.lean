import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.PhiBEqCsPhase
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 10 of 10: `exists_cs_vanishing`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_cs_vanishing
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- **Vanishing Chern–Simons point** at an IVT zero crossing when `A_ω ≠ 0`. -/
theorem exists_cs_vanishing (zArg S : ℝ → ℝ)
    [h : SArgumentIdentification zArg S] [ch : SDeformedVolumeChannel S]
    {a c : ℝ} (ha : 1 < a) (hac : a ≤ c) (hSa : 0 < S a) (hSc : S c < 0)
    (hA : ch.A_ω ≠ 0) :
    ∃ q ∈ Set.Icc a c, (ch.V (ch.u q)).im = 0 := by
  obtain ⟨q, hq, hq0⟩ := exists_zero_crossing h.S_continuousOn ha hac hSa hSc
  have hq1 : 1 < q := lt_of_lt_of_le ha hq.1
  exact ⟨q, hq, cs_im_eq_zero_of_S_eq_zero hq1 hq0 hA⟩

end QOU.QBeta.PhiBSArgumentIdentification
