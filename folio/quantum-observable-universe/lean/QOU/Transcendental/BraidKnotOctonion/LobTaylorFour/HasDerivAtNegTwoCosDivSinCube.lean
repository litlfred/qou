/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.LobTaylorFour.HasDerivAtInvSinSq

/-!
# `LobTaylorFour`, step 2: `hasDerivAt_neg_two_cos_div_sin_cube`

Split from `QOU.Transcendental.BraidKnotOctonion.LobTaylorFour` so that each module carries one archimedean step.

Archimedean step: T3 hasDerivAt_neg_two_cos_div_sin_cube
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `(−2 cos/sin³)′ = 2(sin² + 3cos²)/sin⁴`. -/
theorem hasDerivAt_neg_two_cos_div_sin_cube {t : ℝ} (hs : Real.sin t ≠ 0) :
    HasDerivAt (fun s => -2 * Real.cos s / Real.sin s ^ 3)
      (2 * (Real.sin t ^ 2 + 3 * Real.cos t ^ 2) / Real.sin t ^ 4) t := by
  have h := ((Real.hasDerivAt_cos t).const_mul (-2)).div ((Real.hasDerivAt_sin t).pow 3)
    (pow_ne_zero 3 hs)
  convert h using 1
  simp only [Pi.pow_apply]
  field_simp
  push_cast
  ring

end QOU.Knot.FigureEightVolume
