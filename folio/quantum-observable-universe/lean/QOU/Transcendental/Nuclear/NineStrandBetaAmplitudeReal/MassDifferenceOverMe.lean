import QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal.QbetaOverMe
import QOU.Nuclear.NineStrandBetaAmplitude
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `NineStrandBetaAmplitudeReal`, step 5 of 5: `mass_difference_over_me`

Split from `QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mass_difference_over_me
-/


namespace QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal

open QOU.Nuclear.NineStrandBetaAmplitude


/-- **Conditional on C9-F, C9-H, C9-Λ: `(m_n − m_p)/m_e = 1 + 2·V·log q`.** -/
theorem mass_difference_over_me {q Λ mn mp me ΔF V : ℝ} (hq : 0 < q) (hme : me ≠ 0)
    [NineStrandSaddleFactorises realLog Λ (qUnit q hq) ΔF]
    [NineStrandHopfQuantum mn mp me ΔF] [hΛ : NineStrandKMSScale Λ me V] :
    (mn - mp) / me = 1 + 2 * V * Real.log q := by
  have h := mass_difference_eq realLog Λ (qUnit q hq) mn mp me ΔF
  rw [realLog_qUnit, hΛ.scale] at h
  rw [h]
  field_simp


end QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal
