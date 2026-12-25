/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh
import QOU.Transcendental.MathlibExt.SchlafliBessel.SqrtThreeMulRayLen

/-!
# `ray_end`

Part of the proof of Johansson's Lemma 3.9: bending the contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `ray_end`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem ray_end (x : ℝ) :
    (x + rayLen * rayDir : ℂ) = ((x + rayLen / 2 : ℝ) : ℂ) + Real.pi * I := by
  have h := sqrt_three_mul_rayLen
  apply Complex.ext
  · simp [rayDir]; ring
  · simp [rayDir]; linarith

end MathlibExt.BesselAiry
