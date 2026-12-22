import QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale.BridgeNormSq
import QOU.Nuclear.ObservableComplexVolumeVsFullPotential
import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign

/-!
# `OhtsukiNZBridgeScale`, step 4 of 5: `conventions_scale_ratio_two`

Split from `QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 conventions_scale_ratio_two
-/

set_option autoImplicit false


namespace QOU.QBeta.OhtsukiNZBridgeScale

open QOU.QBeta.ObservableComplexVolumeVsFullPotential
open QOU.QBeta.OhtsukiKappaVsCkSign


/-- **Consequence 3: the two conventions demand bridge scales in ratio 2.**
`κ_shape = 2·κ_pot`, so the full-potential convention's `‖c‖²` target is
exactly half the complex-volume one — the A-binary IS a bridge-scale
binary. -/
theorem conventions_scale_ratio_two :
    2 * Real.pi * kappa1 / kappaCV (Real.sqrt 3)
      = 2 * (2 * Real.pi * kappa1 / kappaFull (Real.sqrt 3)) := by
  rw [kappaFull_eq_two_mul_kappaCV]
  have h : kappaCV (Real.sqrt 3) ≠ 0 := (kappaCV_pos (by positivity)).ne'
  field_simp


end QOU.QBeta.OhtsukiNZBridgeScale
