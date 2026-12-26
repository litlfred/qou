import QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale.ConventionsScaleRatioTwo
import QOU.Nuclear.ObservableComplexVolumeVsFullPotential
import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign

/-!
# `OhtsukiNZBridgeScale`, step 5 of 5: `orderTwoMatch_neg`

Split from `QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 orderTwoMatch_neg
-/

set_option autoImplicit false


namespace QOU.QBeta.OhtsukiNZBridgeScale

open QOU.QBeta.ObservableComplexVolumeVsFullPotential
open QOU.QBeta.OhtsukiKappaVsCkSign


/-- Sign-inversion invariance of the order-`b^2` matching condition: `OrderTwoMatch κA (-c)`
holds if and only if `OrderTwoMatch κA c` holds. -/
theorem orderTwoMatch_neg (κA : ℝ) (c : ℂ) :
    OrderTwoMatch κA (-c) ↔ OrderTwoMatch κA c := by
  dsimp [OrderTwoMatch]
  rw [neg_sq]


end QOU.QBeta.OhtsukiNZBridgeScale
