import QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale
import QOU.Nuclear.ObservableComplexVolumeVsFullPotential
import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign

/-!
# `OhtsukiNZBridgeScale`, step 2 of 5: `bridge_sq_re_zero`

Split from `QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bridge_sq_re_zero
-/

set_option autoImplicit false


namespace QOU.QBeta.OhtsukiNZBridgeScale

open QOU.QBeta.ObservableComplexVolumeVsFullPotential
open QOU.QBeta.OhtsukiKappaVsCkSign


/-- **Consequence 1: the bridge ratio squared is purely imaginary** — the
match forces `arg c ∈ {−π/4, 3π/4}`, i.e. the diagonal-ray geometry of
`ModularRayDiagonalPrune`, derived rather than assumed. -/
theorem bridge_sq_re_zero {κA : ℝ} (hκ : κA ≠ 0) {c : ℂ}
    (h : OrderTwoMatch κA c) : (c ^ 2).re = 0 := by
  have hm := congrArg Complex.re (bridge_sq_mul h)
  simp [Complex.mul_re] at hm
  rcases hm with h0 | h0
  · exact absurd h0 hκ
  · exact h0


end QOU.QBeta.OhtsukiNZBridgeScale
