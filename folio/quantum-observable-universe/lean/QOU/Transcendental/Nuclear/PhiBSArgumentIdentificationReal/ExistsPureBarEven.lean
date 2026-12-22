import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsZeroCrossing
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 7 of 10: `exists_pure_bar_even`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_pure_bar_even
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- **Pure bar-even point** derived from `SArgumentIdentification` and sign flip. -/
theorem exists_pure_bar_even (zArg S : ℝ → ℝ)
    [h : SArgumentIdentification zArg S]
    {a c : ℝ} (ha : 1 < a) (hac : a ≤ c) (hSa : 0 < S a) (hSc : S c < 0) :
    ∃ q ∈ Set.Icc a c,
      phase (fibreB q) (zArg q) = 0 ∧ phiB (fibreB q) (zArg q) = 1 := by
  obtain ⟨q, hq, hq0⟩ := exists_zero_crossing h.S_continuousOn ha hac hSa hSc
  have hq1 : 1 < q := lt_of_lt_of_le ha hq.1
  have hphase : phase (fibreB q) (zArg q) = 0 := by
    rw [h.readout q hq1, hq0]
  refine ⟨q, hq, hphase, ?_⟩
  unfold phiB
  rw [hphase]
  simp

end QOU.QBeta.PhiBSArgumentIdentification
