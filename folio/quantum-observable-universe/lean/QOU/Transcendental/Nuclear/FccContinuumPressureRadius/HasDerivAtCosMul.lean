import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 2 of 10: `hasDerivAt_cos_mul`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_cos_mul
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

lemma hasDerivAt_cos_mul (k r : ℝ) :
    HasDerivAt (fun r => Real.cos (k * r)) (-Real.sin (k * r) * k) r := by
  have h := (Real.hasDerivAt_cos (k * r)).comp r ((hasDerivAt_id r).const_mul k)
  simpa [Function.comp_def] using h

end QOU.Nuclear.FccContinuumPressureRadius
