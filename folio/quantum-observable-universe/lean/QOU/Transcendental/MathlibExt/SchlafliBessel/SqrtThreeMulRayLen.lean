/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos

/-!
# `sqrt_three_mul_rayLen`

Part of the proof of Johansson's Lemma 3.9: bending the contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `sqrt_three_mul_rayLen`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem sqrt_three_mul_rayLen : √3 * (rayLen / 2) = Real.pi := by
  have : √3 ≠ 0 := by positivity
  rw [rayLen]; field_simp

end MathlibExt.BesselAiry
