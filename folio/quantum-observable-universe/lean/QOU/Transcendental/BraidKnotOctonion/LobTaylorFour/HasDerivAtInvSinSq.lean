/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.AbsLobTaylorSaddle

/-!
# `LobTaylorFour`, step 1: `hasDerivAt_inv_sin_sq`

Split from `QOU.Transcendental.BraidKnotOctonion.LobTaylorFour` so that each module carries one archimedean step.

Archimedean step: T3 hasDerivAt_inv_sin_sq
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `(1/sin²)′ = −2 cos/sin³`. -/
theorem hasDerivAt_inv_sin_sq {t : ℝ} (hs : Real.sin t ≠ 0) :
    HasDerivAt (fun s => 1 / Real.sin s ^ 2) (-2 * Real.cos t / Real.sin t ^ 3) t := by
  have h := ((Real.hasDerivAt_sin t).pow 2).inv (pow_ne_zero 2 hs)
  have e : (fun s => 1 / Real.sin s ^ 2) = fun s => (Real.sin s ^ 2)⁻¹ := by
    funext s; rw [one_div]
  rw [e]
  convert h using 1
  simp only [Pi.pow_apply]
  field_simp
  ring

end QOU.Knot.FigureEightVolume
