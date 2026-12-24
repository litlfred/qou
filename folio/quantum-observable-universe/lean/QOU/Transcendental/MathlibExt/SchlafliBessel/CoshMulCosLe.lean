/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.CosRayLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.CoshMulLeOne

/-!
# `cosh_mul_cos_le`

Part of the proof of Johansson's Lemma 3.9: sinh on the ray of angle π/3. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `cosh_mul_cos_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry



theorem cosh_mul_cos_le {a : ℝ} (ha : 0 ≤ a) (ha' : √3 * a ≤ Real.pi) :
    Real.cosh a * Real.cos (√3 * a) ≤ 1 := by
  have hc := cos_ray_le ha ha'
  have h0 := Real.cosh_pos a
  rcases le_total (a ^ 2) 2 with h | h
  · have := cosh_mul_le_one ha
    nlinarith [sq_nonneg a, mul_le_mul_of_nonneg_left hc h0.le, mul_nonneg h0.le (sq_nonneg a)]
  · nlinarith [mul_le_mul_of_nonneg_left hc h0.le]

end MathlibExt.BesselAiry
