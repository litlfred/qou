import QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale.BridgeSqReZero
import QOU.Nuclear.ObservableComplexVolumeVsFullPotential
import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign

/-!
# `OhtsukiNZBridgeScale`, step 3 of 5: `bridge_normSq`

Split from `QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bridge_normSq
-/

set_option autoImplicit false


namespace QOU.QBeta.OhtsukiNZBridgeScale

open QOU.QBeta.ObservableComplexVolumeVsFullPotential
open QOU.QBeta.OhtsukiKappaVsCkSign


/-- **Consequence 2: the bridge scale is locked to the normalization.**
`κ_A²·‖c²‖ = (2πκ₁)²` (division-free): an independent pin of the bridge
scale decides the A-binary, and conversely. -/
theorem bridge_normSq {κA : ℝ} {c : ℂ} (h : OrderTwoMatch κA c) :
    κA ^ 2 * Complex.normSq (c ^ 2) = (2 * Real.pi * kappa1) ^ 2 := by
  have hm := congrArg Complex.normSq (bridge_sq_mul h)
  simp only [Complex.normSq_neg, Complex.normSq_mul, Complex.normSq_I,
    Complex.normSq_ofReal, one_mul] at hm
  linear_combination hm


end QOU.QBeta.OhtsukiNZBridgeScale
