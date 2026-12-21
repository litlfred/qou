import QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal
import QOU.Nuclear.NineStrandBetaAmplitude
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `NineStrandBetaAmplitudeReal`, step 2 of 5: `release_pos`

Split from `QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 release_pos
-/


namespace QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal

open QOU.Nuclear.NineStrandBetaAmplitude


/-- **The release is positive for `q > 1`, `Λ > 0`.** -/
theorem release_pos {q Λ : ℝ} (hq : 1 < q) (hΛ : 0 < Λ) : 0 < 2 * Λ * Real.log q := by
  have := Real.log_pos hq
  positivity


end QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal
